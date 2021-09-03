From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] symlinkJoin: use mkDerivation instead of runCommand
Date: Fri, 03 Sep 2021 15:16:26 +0000
Message-ID: <136597.c912614523@nixpkgs.nixlore.dev>
In-Reply-To: <136597@nixpkgs.nixlore.dev>
References: <136597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136597#issuecomment-912614523
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wouldn't the correct solution here be to patch `runCommand` to support `pname`/`version`?
