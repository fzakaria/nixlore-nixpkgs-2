From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsx-redux: init at 0093bea292920f1d1c3eb7515026b4153fe2e926
Date: Mon, 24 Apr 2023 16:00:50 +0000
Message-ID: <227972.rc1175499601@nixpkgs.nixlore.dev>
In-Reply-To: <227972.patch.622c54da3bd7@nixpkgs.nixlore.dev>
References: <227972@nixpkgs.nixlore.dev> <227972.patch.622c54da3bd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227972#discussion_r1175499601
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/pcsx-redux/default.nix b/pkgs/applications/emulators/pcsx-redux/default.nix
> @@ -0,0 +1,38 @@
> +{ stdenv, lib, fetchFromGitHub, zlib, pkg-config, libuv, curl, ffmpeg, glfw, capstone, freetype, libX11 }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "pcsx-redux";
> +  version = "0093bea292920f1d1c3eb7515026b4153fe2e926";

```suggestion
  version = "unstable-2023-04-18";
```
https://nixos.org/manual/nixpkgs/stable/#sec-package-naming
