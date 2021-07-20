From: "heph2" <heph2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Added Telescope, a w3m-like gemini client
Date: Tue, 20 Jul 2021 16:50:10 +0000
Message-ID: <130630.rc673294911@nixpkgs.nixlore.dev>
In-Reply-To: <130630.rc672415365@nixpkgs.nixlore.dev>
References: <130630@nixpkgs.nixlore.dev> <130630.rc672415365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130630#discussion_r673294911
X-GitHub-Login: heph2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/telescope/default.nix b/pkgs/applications/networking/browsers/telescope/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +, libressl
> +, ncurses
> +}:
> +
> +
> +stdenv.mkDerivation rec {
> +  pname = "telescope";
> +  version = "0.3";

Uh, i'm having troubles with fetchFromGithub and cannot fetch the newest version.
With fetchurl works fine :D
