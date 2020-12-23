From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_testing_bcachefs: 5.8.0-2020.09.07 -> 5.9.0-2020.11.17 // bcachefs-tools: 2020-08-25 -> 2020-11-17
Date: Wed, 23 Dec 2020 15:23:31 +0000
Message-ID: <104197.rc548010688@nixpkgs.nixlore.dev>
In-Reply-To: <104197.patch.9bf997125cd6@nixpkgs.nixlore.dev>
References: <104197@nixpkgs.nixlore.dev> <104197.patch.9bf997125cd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104197#discussion_r548010688
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/bcachefs-tools/default.nix b/pkgs/tools/filesystems/bcachefs-tools/default.nix
> @@ -22,34 +22,22 @@ stdenv.mkDerivation {
> [...]
>    '';
>  
> -  enableParallelBuilding = true;
> -
> -  nativeBuildInputs = [
> -    pkgconfig
> -  ];
> +  nativeBuildInputs = [ pkgconfig ];

this should be pkg-config.
