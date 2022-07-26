From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libhwy: 0.15.0 -> 0.17.0
Date: Tue, 26 Jul 2022 08:49:04 +0000
Message-ID: <182883.rc929697015@nixpkgs.nixlore.dev>
In-Reply-To: <182883.patch.23c31602a919@nixpkgs.nixlore.dev>
References: <182883@nixpkgs.nixlore.dev> <182883.patch.23c31602a919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182883#discussion_r929697015
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libhwy/default.nix b/pkgs/development/libraries/libhwy/default.nix
> @@ -2,25 +2,15 @@
> [...]
> -    sha256 = "sha256-v2HyyHtBydr7QiI83DW1yRv2kWjUOGxFT6mmdrN9XPo=";
> +    hash = "sha256-CHjLD2qXmmggJXm15tdp+Nc/vyUIlrg4ZOvI4FA9lkc=";
>    };
>  
> -  patches = [
> -    # Remove on next release
> -    # https://github.com/google/highway/issues/460
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
