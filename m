From: "georgyo" <georgyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.python-lsp-black: init at 1.0.0
Date: Tue, 27 Jul 2021 13:52:59 +0000
Message-ID: <130327.rc677471957@nixpkgs.nixlore.dev>
In-Reply-To: <130327.patch.5bcc3d05ba6c@nixpkgs.nixlore.dev>
References: <130327@nixpkgs.nixlore.dev> <130327.patch.5bcc3d05ba6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130327#discussion_r677471957
X-GitHub-Login: georgyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-lsp-black/default.nix b/pkgs/development/python-modules/python-lsp-black/default.nix
> @@ -0,0 +1,36 @@
> +{ lib
> +, buildPythonPackage
> +, fetchFromGitHub
> +, black
> +, toml
> +, pytestCheckHook
> +, python-lsp-server
> +, isPy3k

`isPy3k` is unused
