From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gping: 1.2.6 -> 1.2.7
Date: Sat, 29 Jan 2022 23:51:50 +0000
Message-ID: <156969.rc795105613@nixpkgs.nixlore.dev>
In-Reply-To: <156969.patch.de4b6944e02c@nixpkgs.nixlore.dev>
References: <156969@nixpkgs.nixlore.dev> <156969.patch.de4b6944e02c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156969#discussion_r795105613
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/gping/default.nix b/pkgs/tools/networking/gping/default.nix
> @@ -8,26 +8,24 @@
> [...]
> -    sha256 = "sha256-Sxmwuf+iTBTlpfMFCEUp6JyEaoHgmLIKB/gws2KY/xc=";
> +    sha256 = "sha256-7o7Tj0jWFIOLmpHXWT6zcyowm7vnqMDTf0S4zHkWQ2Q=";
>    };
>  
> -  cargoSha256 = "sha256-xEASs6r5zxYJXS+at6aX5n0whGp5qwuNwq6Jh0GM+/4=";
> -
> -  patches = [
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
