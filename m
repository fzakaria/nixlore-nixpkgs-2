From: "jamal" <jamal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gp-saml-gui: init at c557c32
Date: Tue, 10 Nov 2020 16:15:43 +0000
Message-ID: <103244.rc520688431@nixpkgs.nixlore.dev>
In-Reply-To: <103244.rc520417729@nixpkgs.nixlore.dev>
References: <103244@nixpkgs.nixlore.dev> <103244.rc520417729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103244#discussion_r520688431
X-GitHub-Login: jamal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/gp-saml-gui/default.nix b/pkgs/tools/networking/gp-saml-gui/default.nix
> @@ -0,0 +1,27 @@
> +{ lib, python3Packages, fetchFromGitHub, gtk3, gobject-introspection, webkitgtk,
> +  wrapGAppsHook, glib-networking }:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "gp-saml-gui";
> +  version = "c557c32ce9429fec2d7054f63195b30b97cba47d";

Ah, thanks! I wasn't sure how to version this since the author doesn't do versioned releases. Updated.
