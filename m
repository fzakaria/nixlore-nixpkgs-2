From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] online-judge-tools: init at 11.5.1
Date: Sat, 22 Jan 2022 20:22:28 +0000
Message-ID: <146267.rc790181426@nixpkgs.nixlore.dev>
In-Reply-To: <146267.rc753706994@nixpkgs.nixlore.dev>
References: <146267@nixpkgs.nixlore.dev> <146267.rc753706994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146267#discussion_r790181426
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/online-judge-tools/api-client.nix b/pkgs/development/python-modules/online-judge-tools/api-client.nix
> @@ -0,0 +1,41 @@
> +{ appdirs, beautifulsoup4, buildPythonPackage, colorlog, fetchFromGitHub, git
> +, jsonschema, lib, lxml, markdown, python, requests, substituteAll, toml }:
> +
> +let
> +  pythonEnv =
> +    python.withPackages (ps: with ps; [ colorlog jinja2 markdown toml ]);
> +in buildPythonPackage rec {

If nothing of this is propagated this should not be a problem. Please add a comment that other people know that.
