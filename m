From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] deepin(go-packages): init at 20.8
Date: Fri, 03 Feb 2023 10:04:33 +0000
Message-ID: <213522.rc1095617599@nixpkgs.nixlore.dev>
In-Reply-To: <213522.rc1094629767@nixpkgs.nixlore.dev>
References: <213522@nixpkgs.nixlore.dev> <213522.rc1094629767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213522#discussion_r1095617599
X-GitHub-Login: Artturin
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

only the gobject-introspection library is needed here https://github.com/linuxdeepin/go-gir-generator#installation so gir in buildInputs is correct
