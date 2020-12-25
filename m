From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kinit: increase environment limit
Date: Fri, 25 Dec 2020 18:06:25 +0000
Message-ID: <107472.c751277692@nixpkgs.nixlore.dev>
In-Reply-To: <107472@nixpkgs.nixlore.dev>
References: <107472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107472#issuecomment-751277692
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxalica this check can prevent broken input from being passed to program, so it shouldn't be removed, i think.
Increasing it to 1M should be enough for a long time
