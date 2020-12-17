From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reicast: init at 20.04
Date: Thu, 17 Dec 2020 02:36:46 +0000
Message-ID: <93660.rc544767491@nixpkgs.nixlore.dev>
In-Reply-To: <93660.rc544568936@nixpkgs.nixlore.dev>
References: <93660@nixpkgs.nixlore.dev> <93660.rc544568936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93660#discussion_r544767491
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/reicast/default.nix b/pkgs/misc/emulators/reicast/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    cp ./reicast $out/bin
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://reicast.com/";
> +    description = "A multi-platform Sega Dreamcast emulator";
> +    license = with licenses; [ bsd3 gpl2Only lgpl2Only ];
> +    platforms = platforms.linux;

Thanks for the review, done :+1:
