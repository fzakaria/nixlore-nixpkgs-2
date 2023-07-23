From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtfm: init at 0.2.2
Date: Sun, 23 Jul 2023 20:32:33 +0000
Message-ID: <244326.rc1271554543@nixpkgs.nixlore.dev>
In-Reply-To: <244326@nixpkgs.nixlore.dev>
References: <244326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244326#discussion_r1271554543
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rtfm/gtk-docs.nix b/pkgs/applications/misc/rtfm/gtk-docs.nix
> @@ -0,0 +1,77 @@
> [...]
> +, gi-docgen
> +, gobject-introspection
> +, libadwaita
> +, gtk4
> +, pango
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  name = "gtk-docs";

It should get pname+version even if version is just dummy or from rtfm or so
