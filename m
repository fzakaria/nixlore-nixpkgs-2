From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dungeondraft: init at 1.1.0.6
Date: Mon, 04 Sep 2023 03:13:43 +0000
Message-ID: <253034.rc1314399521@nixpkgs.nixlore.dev>
In-Reply-To: <253034.r1608702602@nixpkgs.nixlore.dev>
References: <253034@nixpkgs.nixlore.dev> <253034.r1608702602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253034#discussion_r1314399521
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/dungeondraft/default.nix b/pkgs/applications/graphics/dungeondraft/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +, dpkg
> +, xorg
> +, libGL
> +, udev
> +, pulseaudio
> +, libkrb5
> +, zlib
> +}:

 Arguments should be listed in the order they are used, with the exception of lib, which always goes first. (see https://nixos.org/manual/nixpkgs/stable/#sec-syntax last point).
