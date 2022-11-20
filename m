From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Various buildNpmPackage fixes
Date: Sun, 20 Nov 2022 04:16:52 +0000
Message-ID: <200470.c1321034869@nixpkgs.nixlore.dev>
In-Reply-To: <200470@nixpkgs.nixlore.dev>
References: <200470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200470#issuecomment-1321034869
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some form of nondeterminism is still creeping in, but I just can't tell what. If I build `/nix/store/dmhdi149dv6ajh6z1wgkhq8l6y2jmg59-hosted-git-deps-salted-7s4fkx65dp9x.drv` now, I get the new hash of `tFy...` ([but the old one (`qhm...`) succeeded previously](https://logs.nix.ci/?key=nixos/nixpkgs.200470&attempt_id=bc85ed7b-a29e-46a5-9aa3-96f6bf96fbf9)), but this hash sticks if I run it successively.

Guess I'll wait a few hours and try again, as that's the only thing that's changed since. 😪
