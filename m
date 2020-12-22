From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] microdnf: init at 3.6.0, libdnf: init at 0.55.2
Date: Tue, 22 Dec 2020 19:24:59 +0000
Message-ID: <107348.rc547464624@nixpkgs.nixlore.dev>
In-Reply-To: <107348.patch.638eefae70a0@nixpkgs.nixlore.dev>
References: <107348@nixpkgs.nixlore.dev> <107348.patch.638eefae70a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107348#discussion_r547464624
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/microdnf/default.nix b/pkgs/tools/package-management/microdnf/default.nix
> @@ -0,0 +1,33 @@
> +{ stdenv, fetchFromGitHub, cmake, gettext, libdnf, pkgconfig, glib, libpeas, meson, libsmartcols, pcre, help2man }:

```suggestion
{ stdenv, fetchFromGitHub, cmake, gettext, libdnf, pkg-config, glib, libpeas, meson, libsmartcols, pcre, help2man }:
```
