From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxedo-keyboard: 2019-08-26 -> v3.0.5
Date: Fri, 30 Apr 2021 13:07:54 +0000
Message-ID: <121266.rc623863244@nixpkgs.nixlore.dev>
In-Reply-To: <121266.patch.52365fe35ab0@nixpkgs.nixlore.dev>
References: <121266@nixpkgs.nixlore.dev> <121266.patch.52365fe35ab0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121266#discussion_r623863244
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tuxedo-keyboard/default.nix b/pkgs/os-specific/linux/tuxedo-keyboard/default.nix
> @@ -21,7 +22,7 @@ stdenv.mkDerivation rec {
>    meta = with lib; {
>      description = "Full color keyboard driver for tuxedo computers laptops";
>      homepage = "https://github.com/tuxedocomputers/tuxedo-keyboard/";
> -    license = licenses.gpl2;
> +    license = licenses.gpl3;

Is that gpl3Only or gpl3Plus?
