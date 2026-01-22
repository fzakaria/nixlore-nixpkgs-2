From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Reduce netboot image
Date: Thu, 22 Jan 2026 12:07:22 +0000
Message-ID: <171666.rc2716634812@nixpkgs.nixlore.dev>
In-Reply-To: <171666.patch.d2f0b58ffce7@nixpkgs.nixlore.dev>
References: <171666@nixpkgs.nixlore.dev> <171666.patch.d2f0b58ffce7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171666#discussion_r2716634812
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/iw/default.nix b/pkgs/os-specific/linux/iw/default.nix
> @@ -9,6 +9,8 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-8We76UfdU7uevAwdzvXbatc6wdYITyxvk3bFw2DMTU4=";
>    };
>  
> +  outputs = [ "out" "man" ];

Already applied on `master`.
