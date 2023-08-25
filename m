From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.libtmux: 0.22.1 -> 0.23.0post0
Date: Fri, 25 Aug 2023 03:52:32 +0000
Message-ID: <251205.c1692717123@nixpkgs.nixlore.dev>
In-Reply-To: <251205@nixpkgs.nixlore.dev>
References: <251205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251205#issuecomment-1692717123
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 251205` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- tmuxp
- tmuxp.dist

  6 packages built:

- arsenal
- arsenal.dist
- python310Packages.libtmux
- python310Packages.libtmux.dist
- python311Packages.libtmux
- python311Packages.libtmux.dist

Error Log
```
error: builder for '/nix/store/v3b2rdli9ipwcdwvn94afjc6g2lv9f02-tmuxp-1.28.1.drv' failed with exit code 1;
       last 10 log lines:
       > Finished executing pipBuildPhase
       > installing
       > Executing pipInstallPhase
       > /build/tmuxp-1.28.1/dist /build/tmuxp-1.28.1
       > Processing ./tmuxp-1.28.1-py3-none-any.whl
       > Requirement already satisfied: colorama>=0.3.9 in /nix/store/lmq4rxla1af54vdq0fsq4r79469d33v9-python3.10-colorama-0.4.6/lib/python3.10/site-packages (from tmuxp==1.28.1) (0.4.6)
       > Requirement already satisfied: PyYAML<7.0,>=6.0 in /nix/store/afhq3g5yxk8xsljn8m71h7ifpyn1s80d-python3.10-pyyaml-6.0.1/lib/python3.10/site-packages (from tmuxp==1.28.1) (6.0.1)
       > ERROR: Could not find a version that satisfies the requirement libtmux<0.23.0,>=0.22.1 (from tmuxp) (from versions: none)
       > ERROR: No matching distribution found for libtmux<0.23.0,>=0.22.1
       >
       For full logs, run 'nix-store -l /nix/store/v3b2rdli9ipwcdwvn94afjc6g2lv9f02-tmuxp-1.28.1.drv'.
```
