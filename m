From: "matusf" <matusf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kikit and kicad package set
Date: Mon, 04 Sep 2023 07:18:53 +0000
Message-ID: <249464.rc1314531279@nixpkgs.nixlore.dev>
In-Reply-To: <249464.rc1313469835@nixpkgs.nixlore.dev>
References: <249464@nixpkgs.nixlore.dev> <249464.rc1313469835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249464#discussion_r1314531279
X-GitHub-Login: matusf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -39470,6 +39470,8 @@ with pkgs;
>      with3d = false;
>    };
>  
> +  kicadPackages = recurseIntoAttrs (callPackage ../applications/science/electronics/kicad/packages {});

We intend the `kicadAddons` to be the KiCad addons package set. It's not specific to KiKit. 

Regarding `kicad.addons` vs `kicadAddons` we modeled it after vim/vscode plugins. We don't have a strict preference.
