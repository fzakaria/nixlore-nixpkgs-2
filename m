From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] json-schema-for-humans: init at 0.27.0
Date: Fri, 01 Jan 2021 16:08:14 +0000
Message-ID: <108071.rc550781655@nixpkgs.nixlore.dev>
In-Reply-To: <108071.rc550670778@nixpkgs.nixlore.dev>
References: <108071@nixpkgs.nixlore.dev> <108071.rc550670778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108071#discussion_r550781655
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/json-schema-for-humans/default.nix b/pkgs/development/python-modules/json-schema-for-humans/default.nix
> @@ -0,0 +1,40 @@
> +{ stdenv, buildPythonPackage, fetchFromGitHub, fetchurl
> +, pbr, click, dataclasses-json, htmlmin, jinja2, markdown2, pygments, pytz, pyyaml, requests, pytest, beautifulsoup4
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "json-schema-for-humans";
> +  version = "0.27.0";
> +  src = fetchFromGitHub {

Empty newline here?
