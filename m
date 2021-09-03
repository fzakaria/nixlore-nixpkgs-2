From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] symlinkJoin: use mkDerivation instead of runCommand
Date: Fri, 03 Sep 2021 15:34:21 +0000
Message-ID: <136597.c912626119@nixpkgs.nixlore.dev>
In-Reply-To: <136597@nixpkgs.nixlore.dev>
References: <136597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136597#issuecomment-912626119
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wouldn't the correct solution here be to patch `runCommand` to support `pname`/`version`?

Maybe.

But bypass `runCommand` using `stdenvNoCC.mkDerivation` to build this seems more efficient.

Both ways have so much things that can break xD
