From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi-rbw: 1.1.0 -> 1.2.0
Date: Mon, 14 Aug 2023 20:11:39 +0000
Message-ID: <248543.rc1293923037@nixpkgs.nixlore.dev>
In-Reply-To: <248543.patch.959b599227fd@nixpkgs.nixlore.dev>
References: <248543@nixpkgs.nixlore.dev> <248543.patch.959b599227fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248543#discussion_r1293923037
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -33684,6 +33684,14 @@ with pkgs;
>  
>    rofi-rbw = python3Packages.callPackage ../applications/misc/rofi-rbw { };

Even if "redundant", please set the `enableX11` and `enableWayland` here.
