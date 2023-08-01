From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tamatool: init at 0.1
Date: Tue, 01 Aug 2023 09:50:32 +0000
Message-ID: <234949.rc1280383847@nixpkgs.nixlore.dev>
In-Reply-To: <234949.rc1212298647@nixpkgs.nixlore.dev>
References: <234949@nixpkgs.nixlore.dev> <234949.rc1212298647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234949#discussion_r1280383847
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/tamatool/default.nix b/pkgs/applications/emulators/tamatool/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +, SDL2
> +, SDL2_image
> +
> +# Optionally bundle a ROM file
> +, rom ? null
> +}:
> +
> +stdenv.mkDerivation rec {

Done
