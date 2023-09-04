From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ticktick: init at 1.0.80
Date: Mon, 04 Sep 2023 09:24:28 +0000
Message-ID: <253113.rc1314676194@nixpkgs.nixlore.dev>
In-Reply-To: <253113.patch.ee6a7153f8e5@nixpkgs.nixlore.dev>
References: <253113@nixpkgs.nixlore.dev> <253113.patch.ee6a7153f8e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253113#discussion_r1314676194
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/ticktick/default.nix b/pkgs/applications/office/ticktick/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +, nss
> +, libdrm
> +, mesa
> +, alsa-lib
> +, xdg-utils
> +, systemd
> +}:
> +stdenv.mkDerivation (final: {

The convention is to name the argument finalAttrs, could you change that ?
