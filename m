From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gedit: fix cross compilation
Date: Tue, 11 Jul 2023 15:34:25 +0000
Message-ID: <242756.rc1259918090@nixpkgs.nixlore.dev>
In-Reply-To: <242756.patch.d48573ec1f67@nixpkgs.nixlore.dev>
References: <242756@nixpkgs.nixlore.dev> <242756.patch.d48573ec1f67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242756#discussion_r1259918090
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/gedit/default.nix b/pkgs/applications/editors/gedit/default.nix
> @@ -55,6 +56,7 @@ stdenv.mkDerivation rec {
>      vala
>      wrapGAppsHook
>      gtk-doc
> +    gobject-introspection

:+1: when building without strictDeps gobject-introspection used to come from libpeas propagatedBuildInputs
