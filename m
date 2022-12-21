From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kiwix-tools: init at 3.4.0
Date: Wed, 21 Dec 2022 14:44:10 +0000
Message-ID: <206254.rc1054467735@nixpkgs.nixlore.dev>
In-Reply-To: <206254.rc1054413504@nixpkgs.nixlore.dev>
References: <206254@nixpkgs.nixlore.dev> <206254.rc1054413504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206254#discussion_r1054467735
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kiwix/lib.nix b/pkgs/applications/misc/kiwix/lib.nix
> @@ -51,4 +51,12 @@ stdenv.mkDerivation rec {
>    postPatch = ''
>      patchShebangs scripts
>    '';
> +
> +  meta = with lib; {
> +    description = "Common code base for all Kiwix ports";
> +    homepage = "https://kiwix.org";
> +    license = licenses.gpl3;

good catch! i've updated the licenses. kiwix-desktop (pkgs/applications/misc/kiwix/default.nix) is also gpl3+

<https://github.com/kiwix/kiwix-desktop#license>
