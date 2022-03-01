From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Tue, 01 Mar 2022 20:27:53 +0000
Message-ID: <161788.rc817115965@nixpkgs.nixlore.dev>
In-Reply-To: <161788.patch.3ec2fd8203d3@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev> <161788.patch.3ec2fd8203d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#discussion_r817115965
X-GitHub-Login: davidak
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

Please use fetchFromGitHub.

seem to need including submodule
