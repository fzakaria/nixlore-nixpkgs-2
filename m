From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimix-cursors init at 1.0
Date: Sat, 26 Dec 2020 11:44:47 +0000
Message-ID: <107609.rc548974508@nixpkgs.nixlore.dev>
In-Reply-To: <107609.patch.94a94459c4db@nixpkgs.nixlore.dev>
References: <107609@nixpkgs.nixlore.dev> <107609.patch.94a94459c4db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107609#discussion_r548974508
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/vimix-cursors/default.nix b/pkgs/data/icons/vimix-cursors/default.nix
> @@ -0,0 +1,57 @@
> +{ stdenv, fetchFromGitHub, fetchpatch, xcursorgen, python3Packages, bash }:
> +
> +stdenv.mkDerivation rec {
> +  version = "1.0";
> +  package-name = "vimix-cursors";
> +  name = "${package-name}-${version}";

```suggestion
  pname = "vimix-cursors";
  version = "2020-02-24";
```
