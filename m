From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polar-bookshelf1: init at 1.100.14
Date: Sat, 11 Mar 2023 16:34:07 +0000
Message-ID: <220665.rc1133117505@nixpkgs.nixlore.dev>
In-Reply-To: <220665.patch.e1c9a1995b3a@nixpkgs.nixlore.dev>
References: <220665@nixpkgs.nixlore.dev> <220665.patch.e1c9a1995b3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220665#discussion_r1133117505
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/polar-bookshelf1/default.nix b/pkgs/applications/misc/polar-bookshelf1/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +, libudev0-shim, glibc, curl, openssl, libnghttp2, gsettings-desktop-schemas
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "polar-bookshelf1";
> +  version = "1.100.14";
> +
> +  # fetching a .deb because there's no easy way to package this Electron app

```suggestion
```
