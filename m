From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtfm: init at 0.2.2
Date: Sat, 22 Jul 2023 09:03:36 +0000
Message-ID: <244326.rc1271271458@nixpkgs.nixlore.dev>
In-Reply-To: <244326.rc1271263303@nixpkgs.nixlore.dev>
References: <244326@nixpkgs.nixlore.dev> <244326.rc1271263303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244326#discussion_r1271271458
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rtfm/gtk-docs.nix b/pkgs/applications/misc/rtfm/gtk-docs.nix
> @@ -0,0 +1,77 @@
> [...]
> +, fetchFromGitHub
> +, gi-docgen
> +, gobject-introspection
> +, libadwaita
> +, gtk4
> +, pango
> +}:
> +stdenv.mkDerivation rec {

Thank you so much. There are many contentious issues when it comes to packaging. At the beginning it is not easy to understand, i hope i did it right.
