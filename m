From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lib.path.difference: init
Date: Mon, 09 Jan 2023 21:57:31 +0000
Message-ID: <209375.c1376382760@nixpkgs.nixlore.dev>
In-Reply-To: <209375@nixpkgs.nixlore.dev>
References: <209375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209375#issuecomment-1376382760
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth store paths can't be path value types (since those don't allow string context, but all store paths should have string context to be valid), so I don't think it's a concern here, since this function throws an error if you're passing anything other than a path value.
