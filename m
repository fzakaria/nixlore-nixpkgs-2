From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icinga2: Init at 2.12.3
Date: Fri, 30 Apr 2021 13:31:38 +0000
Message-ID: <120924.rc623879511@nixpkgs.nixlore.dev>
In-Reply-To: <120924.patch.0253c5c241e9@nixpkgs.nixlore.dev>
References: <120924@nixpkgs.nixlore.dev> <120924.patch.0253c5c241e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120924#discussion_r623879511
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/icinga2/default.nix b/pkgs/servers/monitoring/icinga2/default.nix
> @@ -0,0 +1,94 @@
> +{ stdenv, lib, fetchFromGitHub, cmake, flex, bison, systemd, makeWrapper
> +, boost, openssl, monitoring-plugins, mariadb-connector-c, postgresql, zlib

```suggestion
, boost, openssl, mariadb-connector-c, postgresql, zlib
```
That argument is unused.
