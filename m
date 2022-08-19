From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] caroline: init at 0.3.1
Date: Fri, 19 Aug 2022 07:28:20 +0000
Message-ID: <178459.rc949886597@nixpkgs.nixlore.dev>
In-Reply-To: <178459.patch.00f18e18e351@nixpkgs.nixlore.dev>
References: <178459@nixpkgs.nixlore.dev> <178459.patch.00f18e18e351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178459#discussion_r949886597
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/caroline/default.nix b/pkgs/development/libraries/caroline/default.nix
> @@ -0,0 +1,34 @@
> +{stdenv, lib, fetchFromGitHub, vala, meson, ninja, pkg-config, glib, libgee, gtk3}:

```suggestion
{ stdenv, lib, fetchFromGitHub, vala, meson, ninja, pkg-config, glib, libgee, gtk3 }:
```
