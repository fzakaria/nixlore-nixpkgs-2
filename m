From: "returntoreality" <returntoreality@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] indilib: fix udev rules
Date: Wed, 04 Oct 2023 21:52:18 +0000
Message-ID: <258667.rc1346509166@nixpkgs.nixlore.dev>
In-Reply-To: <258667.rc1346431500@nixpkgs.nixlore.dev>
References: <258667@nixpkgs.nixlore.dev> <258667.rc1346431500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258667#discussion_r1346509166
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/astronomy/indilib/indi-3rdparty.nix b/pkgs/development/libraries/science/astronomy/indilib/indi-3rdparty.nix
> @@ -68,6 +74,19 @@ stdenv.mkDerivation rec {
>      "-DWITH_SBIG=off"
>    ];
>  
> +  postFixup = lib.optionals stdenv.isLinux ''

done
