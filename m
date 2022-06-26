From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yamlpath: init at 3.6.3
Date: Sun, 26 Jun 2022 18:12:52 +0000
Message-ID: <147378.rc906854002@nixpkgs.nixlore.dev>
In-Reply-To: <147378.patch.304f58d0926d@nixpkgs.nixlore.dev>
References: <147378@nixpkgs.nixlore.dev> <147378.patch.304f58d0926d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147378#discussion_r906854002
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/yamlpath/default.nix b/pkgs/development/tools/yamlpath/default.nix
> @@ -0,0 +1,45 @@
> +{ lib
> +, python3Packages
> +, fetchFromGitHub
> +, hiera-eyaml
> +}:
> +let
> +  pinned-ruamel-yaml = python3Packages.ruamel-yaml.overridePythonAttrs (

Please use https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#overriding-python-packages-overriding-python-packages
