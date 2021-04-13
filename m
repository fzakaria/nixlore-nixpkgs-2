From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sherpa: compile with --enable-pythia flag
Date: Tue, 13 Apr 2021 14:38:46 +0000
Message-ID: <119333.c818789254@nixpkgs.nixlore.dev>
In-Reply-To: <119333@nixpkgs.nixlore.dev>
References: <119333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119333#issuecomment-818789254
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119333` at a469a7be run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- sherpa

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/science/physics/sherpa/default.nix:31:5:
```
   |
31 |     license = licenses.gpl2;
   |     ^
```
--------

Result of `nixpkgs-review pr 119333` at a469a7be run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- sherpa
