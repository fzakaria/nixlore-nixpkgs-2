From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs/servers: switch to fetchFromGitHub
Date: Sun, 19 Sep 2021 13:31:20 +0000
Message-ID: <138526.rc711745580@nixpkgs.nixlore.dev>
In-Reply-To: <138526.patch.c85679ef62f5@nixpkgs.nixlore.dev>
References: <138526@nixpkgs.nixlore.dev> <138526.patch.c85679ef62f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138526#discussion_r711745580
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/apache-modules/mod_fastcgi/default.nix b/pkgs/servers/http/apache-modules/mod_fastcgi/default.nix
> @@ -1,4 +1,4 @@
> -{ lib, stdenv, fetchurl, apacheHttpd }:
> +{ lib, stdenv, fetchFromGitHub, apacheHttpd }:

```suggestion
{ lib, stdenv, fetchFromGitHub, fetchurl, apacheHttpd }:
```
