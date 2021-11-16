From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] psst: init at 318e069
Date: Tue, 16 Nov 2021 18:27:24 +0000
Message-ID: <134921.rc750550924@nixpkgs.nixlore.dev>
In-Reply-To: <134921.patch.5fbe2575c938@nixpkgs.nixlore.dev>
References: <134921@nixpkgs.nixlore.dev> <134921.patch.5fbe2575c938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134921#discussion_r750550924
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/psst/default.nix b/pkgs/applications/audio/psst/default.nix
> @@ -0,0 +1,30 @@
> +{ lib, rustPlatform, fetchFromGitHub, pkg-config, gtk3, glib,
> +gdk-pixbuf, cairo , pango, dbus, stdenv, darwin ? null }:

```suggestion
gdk-pixbuf, cairo , pango, dbus, stdenv }:
```
