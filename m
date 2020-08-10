From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qcsxcad: init at 0.6.2
Date: Mon, 10 Aug 2020 18:38:30 +0000
Message-ID: <95100.rc468102102@nixpkgs.nixlore.dev>
In-Reply-To: <95100.patch.9906a3b65d40@nixpkgs.nixlore.dev>
References: <95100@nixpkgs.nixlore.dev> <95100.patch.9906a3b65d40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95100#discussion_r468102102
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/qcsxcad/default.nix b/pkgs/applications/science/electronics/qcsxcad/default.nix
> @@ -0,0 +1,52 @@
> +{ stdenv
> +, mkDerivation
> +, fetchFromGitHub
> +, cmake
> +, csxcad
> +, tinyxml
> +, vtkWithQt5
> +, qt5

you should import the individual packages from the qt5 package set
```suggestion
, wrapQtAppsHook
```
