From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fltk: support cross-compilation
Date: Thu, 12 May 2022 17:00:40 +0000
Message-ID: <172280.c1125224506@nixpkgs.nixlore.dev>
In-Reply-To: <172280@nixpkgs.nixlore.dev>
References: <172280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172280#issuecomment-1125224506
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good question! The advantage of building them may be that the API (headers) is slightly tested to be correct, but otherwise it doesn't add much if they aren't executed. Not sure if they're installed, but normally I wouldn't expect tests in $out..?
