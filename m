From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] guile-commonmark: init at 0.1.2; haunt: init at 0.2.4
Date: Thu, 15 Apr 2021 16:58:06 +0000
Message-ID: <119542.rc614242008@nixpkgs.nixlore.dev>
In-Reply-To: <119542.patch.03ba2b5039ab@nixpkgs.nixlore.dev>
References: <119542@nixpkgs.nixlore.dev> <119542.patch.03ba2b5039ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119542#discussion_r614242008
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/guile-modules/guile-gnome/default.nix b/pkgs/development/guile-modules/guile-gnome/default.nix
> @@ -10,20 +24,35 @@ stdenv.mkDerivation rec {
> [...]
> +    guile-cairo
> +    gwrap
> +    libglade
> +    libgnome
> +    libgnomecanvas
> +    libgnomeui
> +    pango
> +    pkg-config

nativeBuildInputs
