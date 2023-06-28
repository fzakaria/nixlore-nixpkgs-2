From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alternative-toolbar: init at 0.20.3
Date: Wed, 28 Jun 2023 16:00:34 +0000
Message-ID: <238911.rc1245445635@nixpkgs.nixlore.dev>
In-Reply-To: <238911.patch.425380cc9429@nixpkgs.nixlore.dev>
References: <238911@nixpkgs.nixlore.dev> <238911.patch.425380cc9429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238911#discussion_r1245445635
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/rhythmbox/extensions/alternative-toolbar/default.nix b/pkgs/applications/audio/rhythmbox/extensions/alternative-toolbar/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, fetchFromGitHub, rhythmbox, pkg-config, which, intltool, glib, gst_all_1, gtk3, libpeas, gobject-introspection, autoconf, automake, python3 }:
> +
> +stdenv.mkDerivation rec {
> +    name = "rhythmbox-extension-alternative-toolbar";

It might be a good idea to use a shorter name.
