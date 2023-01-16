From: "wackbyte" <wackbyte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tetrio-plus: 0.23.13 -> 0.25.2
Date: Mon, 16 Jan 2023 04:44:29 +0000
Message-ID: <211006.rc1070835167@nixpkgs.nixlore.dev>
In-Reply-To: <211006.patch.562403785508@nixpkgs.nixlore.dev>
References: <211006@nixpkgs.nixlore.dev> <211006.patch.562403785508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211006#discussion_r1070835167
X-GitHub-Login: wackbyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/tetrio-desktop/tetrio-plus.nix b/pkgs/games/tetrio-desktop/tetrio-plus.nix
> @@ -2,10 +2,10 @@
> [...]
>    pname = "tetrio-plus";
> -  version = "0.23.13";
> +  version = "0.25.2";
>  
>    src = fetchzip {
> -    url = "https://gitlab.com/UniQMG/tetrio-plus/uploads/a9647feffc484304ee49c4d3fd4ce718/tetrio-plus_0.23.13_app.asar.zip";
> +    url = "https://gitlab.com/UniQMG/tetrio-plus/uploads/5c720489d2bcd35629b4f8a1f36d28b1/tetrio-plus_0.25.2_app.asar.zip";
>      sha256 = "sha256-NSOVZjm4hDXH3f0gFG8ijLmdUTyMRFYGhxpwysoYIVg=";

it looks like you forgot to update the hash :) it should be `sha256-8Xc2wftRYIMZ2ee67IJEIGGrAAS02CL0XzDqQ/luYVE=`
