From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] littlegptracker: init at unstable-2019-04-14
Date: Wed, 23 Sep 2020 17:04:57 +0000
Message-ID: <91766.rc493751575@nixpkgs.nixlore.dev>
In-Reply-To: <91766.rc484988760@nixpkgs.nixlore.dev>
References: <91766@nixpkgs.nixlore.dev> <91766.rc484988760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91766#discussion_r493751575
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/littlegptracker/default.nix b/pkgs/applications/audio/littlegptracker/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  buildInputs = [
> +    SDL
> +  ]
> +  ++ stdenv.lib.optional stdenv.isDarwin Foundation
> +  ++ stdenv.lib.optional stdenv.isLinux jack2;
> +
> +  patches = [
> +    ./0001-Remove-coherency-checks.patch

Done!
