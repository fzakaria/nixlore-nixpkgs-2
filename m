From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.sphinxHook: Add support for multiple builders
Date: Tue, 23 Aug 2022 17:06:41 +0000
Message-ID: <188032.rc952901892@nixpkgs.nixlore.dev>
In-Reply-To: <188032.patch.19f4e14dcff3@nixpkgs.nixlore.dev>
References: <188032@nixpkgs.nixlore.dev> <188032.patch.19f4e14dcff3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188032#discussion_r952901892
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/sphinx-hook.sh b/pkgs/development/interpreters/python/hooks/sphinx-hook.sh
> @@ -1,20 +1,14 @@
> [...]
> -#
> -# Name of the directory relative to ${doc:-$out}/share/doc is normally also
> -# deduced automatically, but can be overridden with $sphinxOutdir variable.
> -#
> -# Sphinx build system can depend on arbitrary amount of python modules, client
> -# code is responsible for ensuring that all dependencies are present.
> +# shellcheck shell=bash
> +echo "Sourcing pytest-check-hook"

sourcing pytest-check-hook? or sphinx-hook?
