From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reicast: init at 20.04
Date: Wed, 29 Jul 2020 09:24:48 +0000
Message-ID: <93660.rc462162864@nixpkgs.nixlore.dev>
In-Reply-To: <93660.patch.ca7f93177f2d@nixpkgs.nixlore.dev>
References: <93660@nixpkgs.nixlore.dev> <93660.patch.ca7f93177f2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93660#discussion_r462162864
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/reicast/default.nix b/pkgs/misc/emulators/reicast/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    mkdir -p $out/bin
> +    cp ./reicast $out/bin
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://reicast.com/";
> +    description = "A multi-platform Sega Dreamcast emulator";
> +    license = with licenses; [ bsd3 gpl2 lgpl2 ];

gpl2/lgpl2 are deprecated, use gpl2Plus/lgpl2Plus or gpl2Only/lgpl2Only instead.
