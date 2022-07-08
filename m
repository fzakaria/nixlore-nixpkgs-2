From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Test errors when building git from source on armv7l-linux
Date: Fri, 08 Jul 2022 19:53:31 +0000
Message-ID: <174934.c1179315521@nixpkgs.nixlore.dev>
In-Reply-To: <174934@nixpkgs.nixlore.dev>
References: <174934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174934#issuecomment-1179315521
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> - multi-user?: `no`

Single-user nix is crippled, it's probably the reason `git` build is failing for you. I have a [hydra](https://hydra.armv7l.xyz/project/nixpkgs) instance building some packages for `armv7l-linux`, and there seems to be no issues with `git` package.
