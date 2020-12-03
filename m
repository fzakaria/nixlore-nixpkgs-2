From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libslirp: 4.3.1 -> 4.4.0
Date: Thu, 03 Dec 2020 00:48:12 +0000
Message-ID: <105730.rc534582481@nixpkgs.nixlore.dev>
In-Reply-To: <105730.patch.1be78b23d088@nixpkgs.nixlore.dev>
References: <105730@nixpkgs.nixlore.dev> <105730.patch.1be78b23d088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105730#discussion_r534582481
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libslirp/default.nix b/pkgs/development/libraries/libslirp/default.nix
> @@ -9,25 +9,16 @@
> [...]
>      rev = "v${version}";
> -    sha256 = "0pzgjj2x2vrjshrzrl2x39xp5lgwg4b4y9vs8xvadh1ycl10v3fv";
> +    sha256 = "0abh337jvij664w65zszjql42n720zzfap0ab0amr4qcvkzw7bjx";
>    };
>  
> -  patches = [
> -    # remove >4.3.1
> -    (fetchpatch {

Please also remove fetchpatch from the inputs.
