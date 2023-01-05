From: "hugosenari" <hugosenari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quartus-prime-lite: add missing libcrypt.so.1
Date: Thu, 05 Jan 2023 18:18:36 +0000
Message-ID: <208972.rc1062762655@nixpkgs.nixlore.dev>
In-Reply-To: <208972.patch.8065069c54c2@nixpkgs.nixlore.dev>
References: <208972@nixpkgs.nixlore.dev> <208972.patch.8065069c54c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208972#discussion_r1062762655
X-GitHub-Login: hugosenari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/quartus-prime/default.nix b/pkgs/applications/editors/quartus-prime/default.nix
> @@ -32,6 +32,7 @@ in buildFHSUserEnv rec {
>      fontconfig = pkgs.fontconfig.override { inherit freetype; };
>      libXft = pkgs.xorg.libXft.override { inherit freetype fontconfig; };
>    in [
> +    libxcrypt

**💭 thought:** It should come after libudev in 'common' session?
