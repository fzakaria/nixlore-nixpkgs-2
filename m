From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] seafile-client: 8.0.7 -> 9.0.2
Date: Mon, 29 May 2023 06:16:11 +0000
Message-ID: <223575.rc1208946980@nixpkgs.nixlore.dev>
In-Reply-To: <223575.patch.a28d962e11d3@nixpkgs.nixlore.dev>
References: <223575@nixpkgs.nixlore.dev> <223575.patch.a28d962e11d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223575#discussion_r1208946980
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/seafile-client/default.nix b/pkgs/applications/networking/seafile-client/default.nix
> @@ -1,23 +1,44 @@
> -{ mkDerivation, lib, fetchFromGitHub, pkg-config, cmake, qtbase, qttools
> -, seafile-shared, jansson, libsearpc
> -, withShibboleth ? true, qtwebengine }:
> +{ mkDerivation
> +, lib

```suggestion
{ lib
```
