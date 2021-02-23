From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.batchgenerators: 0.20.1 -> 0.21
Date: Tue, 23 Feb 2021 08:51:28 +0000
Message-ID: <114025.rc580858928@nixpkgs.nixlore.dev>
In-Reply-To: <114025.patch.7d16a4f56a52@nixpkgs.nixlore.dev>
References: <114025@nixpkgs.nixlore.dev> <114025.patch.7d16a4f56a52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114025#discussion_r580858928
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/batchgenerators/default.nix b/pkgs/development/python-modules/batchgenerators/default.nix
> @@ -16,26 +16,18 @@
> [...]
> -    sha256 = "1f91yflv9rschyl5bnfn735hp1rxrzcxkx18aajmlzb067h0ip8m";
> +    sha256 = "16bk4r0q3m2c9fawpmj4l7kz0x3fyv1spb92grf44gmyricq3jdb";
>  
>    };
>  
> -  patches = [
> -    # lift Pillow bound; should be merged in next release
> -    (fetchpatch {

Please remove fetchpatch from inputs.
