From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klavaro: 3.08 -> 3.10
Date: Tue, 02 Jun 2020 12:54:10 +0000
Message-ID: <89352.rc433851791@nixpkgs.nixlore.dev>
In-Reply-To: <89352.patch.9a36fe96a518@nixpkgs.nixlore.dev>
References: <89352@nixpkgs.nixlore.dev> <89352.patch.9a36fe96a518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89352#discussion_r433851791
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/klavaro/default.nix b/pkgs/games/klavaro/default.nix
> @@ -1,12 +1,12 @@
> -{ stdenv, fetchurl, makeWrapper, pkgconfig, intltool, curl, gtk3 }:
> +{ stdenv, fetchurl, makeWrapper, pkgconfig, intltool, curl, file, gtk3 }:

Formatting: best practice is to have each on a separate line, and roughly alphabetize everything after makeWrapper.

i.e.:
```
{ stdenv
, fetchurl
, makeWrapper
, curl
...
}:
