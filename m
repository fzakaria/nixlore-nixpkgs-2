From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Tue, 26 Apr 2022 11:43:01 +0000
Message-ID: <161788.rc858612890@nixpkgs.nixlore.dev>
In-Reply-To: <161788.rc817115965@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev> <161788.rc817115965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#discussion_r858612890
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/calamares/default.nix b/pkgs/tools/misc/calamares/default.nix
> @@ -1,24 +1,26 @@
> [...]
>  
>  mkDerivation rec {
>    pname = "calamares";
> -  version = "3.2.44.3";
> +  version = "3.2.49.1";
>  
>    # release including submodule
>    src = fetchurl {

Whats the difference between the source and the release tarballs?
