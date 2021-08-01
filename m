From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcsh: 6.22.03 -> 6.22.04
Date: Sun, 01 Aug 2021 03:38:02 +0000
Message-ID: <132274.rc680443355@nixpkgs.nixlore.dev>
In-Reply-To: <132274.patch.bbf384f4cd71@nixpkgs.nixlore.dev>
References: <132274@nixpkgs.nixlore.dev> <132274.patch.bbf384f4cd71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132274#discussion_r680443355
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/tcsh/default.nix b/pkgs/shells/tcsh/default.nix
> @@ -28,23 +28,23 @@ stdenv.mkDerivation rec {
> [...]
>        - history mechanism
>        - job control
>      '';
> -    homepage = "https://www.tcsh.org/";
>      license = licenses.bsd2;
>      maintainers = with maintainers; [ AndersonTorres ];
> -    platforms = platforms.linux ++ platforms.darwin;
> +    platforms = platforms.unix ++ platforms.darwin;

unix already includes darwin
