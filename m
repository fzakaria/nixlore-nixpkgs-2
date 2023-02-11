From: "camillemndn" <camillemndn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyseerr: init at 1.2.1
Date: Sat, 11 Feb 2023 18:13:31 +0000
Message-ID: <200599.rc1103674186@nixpkgs.nixlore.dev>
In-Reply-To: <200599.patch.210e34b9d83c@nixpkgs.nixlore.dev>
References: <200599@nixpkgs.nixlore.dev> <200599.patch.210e34b9d83c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200599#discussion_r1103674186
X-GitHub-Login: camillemndn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/jellyseerr/default.nix b/pkgs/servers/jellyseerr/default.nix
> @@ -0,0 +1,59 @@
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +, makeWrapper
> +, mkYarnPackage
> +, nodejs
> +, sqlite
> +, pkgs

```
, python3
```
