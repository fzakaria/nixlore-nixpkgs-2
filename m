From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] graylog: init at 4.0.8, 4.3.9, 5.0.2
Date: Fri, 12 May 2023 12:54:01 +0000
Message-ID: <197524.rc1192330861@nixpkgs.nixlore.dev>
In-Reply-To: <197524.patch.c7629a78b771@nixpkgs.nixlore.dev>
References: <197524@nixpkgs.nixlore.dev> <197524.patch.c7629a78b771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197524#discussion_r1192330861
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/graylog/plugins.nix b/pkgs/tools/misc/graylog/plugins.nix
> @@ -1,4 +1,4 @@
> -{ pkgs,  lib, stdenv, fetchurl, unzip, graylog }:
> +{ pkgs,  lib, stdenv, fetchurl, unzip, graylog-5_0 }:
>  
>  with pkgs.lib;

```suggestion
{ lib, stdenv, fetchurl, unzip, graylog-5_0 }:

with lib;
```
