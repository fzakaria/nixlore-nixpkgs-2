From: "0xd61" <0xd61@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gf: init at unstable-2022-06-22
Date: Sun, 03 Jul 2022 15:35:52 +0000
Message-ID: <179500.rc912503509@nixpkgs.nixlore.dev>
In-Reply-To: <179500.rc912419421@nixpkgs.nixlore.dev>
References: <179500@nixpkgs.nixlore.dev> <179500.rc912419421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179500#discussion_r912503509
X-GitHub-Login: 0xd61
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/gf/default.nix b/pkgs/development/tools/misc/gf/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +, stdenv
> +, makeWrapper
> +, fetchFromGitHub
> +, libX11
> +, pkg-config
> +, gdb
> +, freetype
> +, freetypeSupport ? false

done
