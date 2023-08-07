From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] numba: Fix build with numpy 1.25
Date: Mon, 07 Aug 2023 06:15:14 +0000
Message-ID: <246727.c1667248434@nixpkgs.nixlore.dev>
In-Reply-To: <246727@nixpkgs.nixlore.dev>
References: <246727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246727#issuecomment-1667248434
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uh, weird.  The source doesn't have the same hash anymore?
```
$ nix build -f. python3.pkgs.numba.src
error: hash mismatch in fixed-output derivation '/nix/store/320pzc8l2q8wkpbzk95qgvbv9hbjrspx-source.drv':
         specified: sha256-9YmIX+ydDA7xcPqjDus1LSrAhsgv6eVpKLZVzX8Cv0w=
            got:    sha256-Wm1sV4uS/Xkz1BkT2xNmwgBZS0X8YziC6jlbfolXGB8=
```
