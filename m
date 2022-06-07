From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] subversion: enable darwin keychain support
Date: Tue, 07 Jun 2022 22:43:38 +0000
Message-ID: <176730.rc891767076@nixpkgs.nixlore.dev>
In-Reply-To: <176730.patch.668e602ad109@nixpkgs.nixlore.dev>
References: <176730@nixpkgs.nixlore.dev> <176730.patch.668e602ad109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176730#discussion_r891767076
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/subversion/default.nix b/pkgs/applications/version-management/subversion/default.nix
> @@ -8,7 +8,7 @@
>  , lib, stdenv, fetchurl, apr, aprutil, zlib, sqlite, openssl, lz4, utf8proc
>  , autoconf, libtool
>  , apacheHttpd ? null, expat, swig ? null, jdk ? null, python3 ? null, py3c ? null, perl ? null
> -, sasl ? null, serf ? null
> +, sasl ? null, serf ? null, darwin ? null

```suggestion
, sasl ? null, serf ? null, darwin
```
Darwin is not null.
