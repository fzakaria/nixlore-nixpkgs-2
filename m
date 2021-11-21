From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] aws-c-*: bump to latest
Date: Sun, 21 Nov 2021 13:20:30 +0000
Message-ID: <146824.rc753799446@nixpkgs.nixlore.dev>
In-Reply-To: <146824.patch.592924102351@nixpkgs.nixlore.dev>
References: <146824@nixpkgs.nixlore.dev> <146824.patch.592924102351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146824#discussion_r753799446
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/s2n-tls/default.nix b/pkgs/development/libraries/s2n-tls/default.nix
> @@ -7,23 +7,15 @@
> [...]
>      rev = "v${version}";
> -    sha256 = "sha256-6XqBpNURU8fzGkTt4jsijgMiOkzMebmLmPAq8yQsTg4=";
> +    sha256 = "sha256-gd91thIcJO6Bhn1ENkW0k2iDzu1CvSYwWVv0VEM9umU=";
>    };
>  
> -  patches = [
> -    # Fix FindLibCrypto paths (https://github.com/aws/s2n-tls/pull/3067)
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
