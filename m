From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.univers: init at 30.7.0
Date: Fri, 05 Aug 2022 23:42:14 +0000
Message-ID: <182562.rc939447627@nixpkgs.nixlore.dev>
In-Reply-To: <182562.patch.6f67f8505181@nixpkgs.nixlore.dev>
References: <182562@nixpkgs.nixlore.dev> <182562.patch.6f67f8505181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182562#discussion_r939447627
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/univers/default.nix b/pkgs/development/python-modules/univers/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +, pyparsing
> +, semantic-version
> +, semver
> +, black
> +, commoncode
> +, pytestCheckHook
> +, saneyaml
> +}: buildPythonPackage rec {

Please separate `}:` and `buildPythonPackage` with two newlines
