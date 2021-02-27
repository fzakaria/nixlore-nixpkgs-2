From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimiv-qt: init at 0.8.0
Date: Sat, 27 Feb 2021 09:13:03 +0000
Message-ID: <114507.rc584094469@nixpkgs.nixlore.dev>
In-Reply-To: <114507.patch.4b1a7d1498f0@nixpkgs.nixlore.dev>
References: <114507@nixpkgs.nixlore.dev> <114507.patch.4b1a7d1498f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114507#discussion_r584094469
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/vimiv-qt/default.nix b/pkgs/applications/graphics/vimiv-qt/default.nix
> @@ -0,0 +1,48 @@
> +{ stdenv,
> +  lib,
> +  fetchFromGitHub,
> +  python39Packages,
> +  qt5 }:
> +
> +with python39Packages;
> +buildPythonApplication rec {

```suggestion
python39Packages.buildPythonApplication rec {
```
