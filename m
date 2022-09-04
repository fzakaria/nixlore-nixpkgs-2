From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ibus: 1.5.26 -> 1.5.27
Date: Sun, 04 Sep 2022 16:49:56 +0000
Message-ID: <187913.rc962341904@nixpkgs.nixlore.dev>
In-Reply-To: <187913.patch.40fede29e34a@nixpkgs.nixlore.dev>
References: <187913@nixpkgs.nixlore.dev> <187913.patch.40fede29e34a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187913#discussion_r962341904
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/ibus/default.nix b/pkgs/tools/inputmethods/ibus/default.nix
> @@ -60,22 +60,16 @@ in
> [...]
>      rev = version;
> -    sha256 = "7Vuj4Gyd+dLUoCkR4SPkfGPwVQPRo2pHk0pRAsmtjxc=";
> +    sha256 = "sha256-DwX7SYRb18C0Lz2ySPS3yV99Q1xQezs0Ls2P7Rbtk5Q=";
>    };
>  
>    patches = [
> -    # Fixes systemd unit installation path https://github.com/ibus/ibus/pull/2388
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
