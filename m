From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mvapich: init at 2.3.6
Date: Tue, 01 Jun 2021 19:39:20 +0000
Message-ID: <125267.c852395733@nixpkgs.nixlore.dev>
In-Reply-To: <125267@nixpkgs.nixlore.dev>
References: <125267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125267#issuecomment-852395733
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125267` at 95bcd74d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- mvapich

  2 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'CC="gfortran"' doesn't match anything in file '/nix/store/2ifxld2sh6d6y98c06fk6mb0xhmvapv4-mvapich-2.3.6/bin/mpifort'
Near pkgs/development/libraries/mvapich/default.nix:67:0:
```
   |
67 |     description = "MPI-3.1 implementation optimized for Infiband transport";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'CC="g++"' doesn't match anything in file '/nix/store/2ifxld2sh6d6y98c06fk6mb0xhmvapv4-mvapich-2.3.6/bin/mpicxx'
Near pkgs/development/libraries/mvapich/default.nix:67:0:
```
   |
67 |     description = "MPI-3.1 implementation optimized for Infiband transport";
   | ^
```
