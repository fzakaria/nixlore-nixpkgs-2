From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mkpasswd: Include support for more hash methods
Date: Fri, 29 Oct 2021 14:35:43 +0000
Message-ID: <143661.rc739288912@nixpkgs.nixlore.dev>
In-Reply-To: <143661.patch.365f3a591876@nixpkgs.nixlore.dev>
References: <143661@nixpkgs.nixlore.dev> <143661.patch.365f3a591876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143661#discussion_r739288912
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/mkpasswd/default.nix b/pkgs/tools/security/mkpasswd/default.nix
> @@ -1,11 +1,11 @@
> -{ lib, stdenv, whois, perl }:
> +{ lib, stdenv, whois, libxcrypt, perl, pkg-config }:
>  
>  stdenv.mkDerivation {
>    name = "mkpasswd-${whois.version}";

```suggestion
  pname = "mkpasswd";
  inherit (whois) version;
```
