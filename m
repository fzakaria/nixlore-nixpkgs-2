From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook-open-on-gh: 2.2.0 -> 2.3.0
Date: Thu, 29 Dec 2022 01:32:19 +0000
Message-ID: <200161.rc1058681613@nixpkgs.nixlore.dev>
In-Reply-To: <200161.patch.48043e4cb1bd@nixpkgs.nixlore.dev>
References: <200161@nixpkgs.nixlore.dev> <200161.patch.48043e4cb1bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200161#discussion_r1058681613
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/mdbook-open-on-gh/default.nix b/pkgs/tools/text/mdbook-open-on-gh/default.nix
> @@ -2,25 +2,16 @@
> [...]
> -    hash = "sha256-x7ESuXoF5dYnJZpgDyYliVixCG4w/VX/Vhm3VqxsiEI=";
> +    rev = version;
> +    hash = "sha256-omQTyJ7XKRBjX8jyWLONajAYnwr93nElrwDLdvs2MxM=";
>    };
>  
> -  cargoPatches = [
> -    # https://github.com/badboy/mdbook-open-on-gh/pull/7
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
