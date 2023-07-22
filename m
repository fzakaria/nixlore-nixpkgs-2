From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtfm: init at 0.2.2
Date: Sat, 22 Jul 2023 09:14:09 +0000
Message-ID: <244326.rc1271272310@nixpkgs.nixlore.dev>
In-Reply-To: <244326.rc1271263303@nixpkgs.nixlore.dev>
References: <244326@nixpkgs.nixlore.dev> <244326.rc1271263303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244326#discussion_r1271272310
X-GitHub-Login: drupol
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

I'll review it when I'm back on a decent laptop
