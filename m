From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Plasma 5.27
Date: Tue, 14 Feb 2023 14:11:13 +0000
Message-ID: <211767.rc1105875646@nixpkgs.nixlore.dev>
In-Reply-To: <211767.patch.0091bd63464b@nixpkgs.nixlore.dev>
References: <211767@nixpkgs.nixlore.dev> <211767.patch.0091bd63464b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211767#discussion_r1105875646
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/kinfocenter/default.nix b/pkgs/desktops/plasma-5/kinfocenter/default.nix
> @@ -99,6 +99,6 @@ mkDerivation {
>    # the same directory, while it is actually located in a completely different
>    # store path
>    preFixup = ''
> -    ln -sf ${lib.getExe systemsettings} $out/bin/kinfocenter
> +    ln -sf ${systemsettings}/bin/systemsettings $out/bin/kinfocenter

Just curious: does `getExe` break anything here?
