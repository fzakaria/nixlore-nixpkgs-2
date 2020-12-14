From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qusb2snes: init at 0.7.19.1
Date: Mon, 14 Dec 2020 03:04:34 +0000
Message-ID: <106836.rc542080608@nixpkgs.nixlore.dev>
In-Reply-To: <106836.patch.49c216948cbf@nixpkgs.nixlore.dev>
References: <106836@nixpkgs.nixlore.dev> <106836.patch.49c216948cbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106836#discussion_r542080608
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/qusb2snes/default.nix b/pkgs/applications/networking/qusb2snes/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  nativeBuildInputs = [ qmake ];
> +
> +  qmakeFlags = [ "${src}/QUsb2snes.pro" ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp ./QUsb2Snes $out/bin
> +  '';

A `meta` section is missing.
