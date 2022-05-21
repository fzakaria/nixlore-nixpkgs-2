From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.protonvpn-nm-lib: add dependencies
Date: Sat, 21 May 2022 18:47:42 +0000
Message-ID: <172939.rc878748396@nixpkgs.nixlore.dev>
In-Reply-To: <172939.patch.2361dc9f4a00@nixpkgs.nixlore.dev>
References: <172939@nixpkgs.nixlore.dev> <172939.patch.2361dc9f4a00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172939#discussion_r878748396
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6752,7 +6752,9 @@ in {
>  
>    protonup = callPackage ../development/python-modules/protonup { };
>  
> -  protonvpn-nm-lib = callPackage ../development/python-modules/protonvpn-nm-lib { };
> +  protonvpn-nm-lib = callPackage ../development/python-modules/protonvpn-nm-lib {
> +    systemd-pkgs = pkgs.systemd;

Is there a systemd python library? If not please keep the name.
