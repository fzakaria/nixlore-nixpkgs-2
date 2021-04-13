From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add PeerTube package (v3.1.0), without module
Date: Tue, 13 Apr 2021 12:04:04 +0000
Message-ID: <119319.rc612382715@nixpkgs.nixlore.dev>
In-Reply-To: <119319.patch.db529c23ccbc@nixpkgs.nixlore.dev>
References: <119319@nixpkgs.nixlore.dev> <119319.patch.db529c23ccbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119319#discussion_r612382715
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/peertube/default.nix b/pkgs/servers/peertube/default.nix
> @@ -0,0 +1,121 @@
> +{ light ? null, pkgs, stdenv, lib, fetchurl, fetchFromGitHub, callPackage
> +, nodejs ? pkgs.nodejs-14_x

```suggestion
, nodejs
```
