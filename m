From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xborders: init at 3.4
Date: Wed, 22 Feb 2023 01:25:11 +0000
Message-ID: <217402.rc1113731574@nixpkgs.nixlore.dev>
In-Reply-To: <217402.r1308388499@nixpkgs.nixlore.dev>
References: <217402@nixpkgs.nixlore.dev> <217402.r1308388499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217402#discussion_r1113731574
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/xborders/default.nix b/pkgs/applications/window-managers/xborders/default.nix
> @@ -0,0 +1,39 @@
> +{ lib, python3Packages, fetchFromGitHub, libwnck, gtk3, libnotify, wrapGAppsHook, gobject-introspection }:
> +
> +with python3Packages; buildPythonPackage rec {

```suggestion
buildPythonPackage rec {
```

Do not abuse `with`.
