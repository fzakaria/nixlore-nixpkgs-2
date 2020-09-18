From: "prehonor" <prehonor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_how_to_install_r_pakage_in_Rstudio_on_Nixos=EF=BC=9F?=
Date: Fri, 18 Sep 2020 05:41:28 +0000
Message-ID: <98048.c694665099@nixpkgs.nixlore.dev>
In-Reply-To: <98048@nixpkgs.nixlore.dev>
References: <98048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98048#issuecomment-694665099
X-GitHub-Login: prehonor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I use rstudioWrapper and override packages.
> Like this: (rstudioWrapper.override { packages = with rPackages; [ foreign readxl ]; })

Thank you , I add the dependency of rJava package according to https://github.com/NixOS/nixpkgs-channels/blob/nixos-20.03/pkgs/development/r-modules/default.nix ,that works.
