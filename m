From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkchromecast: add qt5.qtwayland
Date: Tue, 27 Jun 2023 14:35:53 +0000
Message-ID: <238002.rc1243860853@nixpkgs.nixlore.dev>
In-Reply-To: <238002.patch.50fe7ed8d635@nixpkgs.nixlore.dev>
References: <238002@nixpkgs.nixlore.dev> <238002.patch.50fe7ed8d635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238002#discussion_r1243860853
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mkchromecast/default.nix b/pkgs/applications/networking/mkchromecast/default.nix
> @@ -27,17 +28,18 @@ let packages = [
>  ] ++ lib.optionals stdenv.isLinux [ pulseaudio ];
>  
>  in
> -python3Packages.buildPythonApplication rec {
> +python3Packages.buildPythonApplication {

Seems unused from lsp
