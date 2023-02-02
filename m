From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] deepin(go-packages): init at 20.8
Date: Thu, 02 Feb 2023 14:48:09 +0000
Message-ID: <213522.rc1094629767@nixpkgs.nixlore.dev>
In-Reply-To: <213522.patch.ea00098756a2@nixpkgs.nixlore.dev>
References: <213522@nixpkgs.nixlore.dev> <213522.patch.ea00098756a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213522#discussion_r1094629767
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/go-package/go-gir-generator/default.nix b/pkgs/desktops/deepin/go-package/go-gir-generator/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +, fetchFromGitHub
> +, go
> +, pkg-config
> +, libgudev
> +, gobject-introspection
> +}:
> +
> +stdenv.mkDerivation rec {

FYI @Artturin
