From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyload-ng: init at 0.5.0b3.dev72
Date: Wed, 24 May 2023 09:38:39 +0000
Message-ID: <233100.rc1203800363@nixpkgs.nixlore.dev>
In-Reply-To: <233100.r1441386721@nixpkgs.nixlore.dev>
References: <233100@nixpkgs.nixlore.dev> <233100.r1441386721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233100#discussion_r1203800363
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyload-ng/default.nix b/pkgs/development/python-modules/pyload-ng/default.nix
> @@ -0,0 +1,56 @@
> +{ lib, fetchPypi, buildPythonPackage, pythonOlder, setuptools, flask-themes2, flask, cheroot, flask-session, pycurl, flask-compress, flask-babel, flask-caching, filetype, semver, bitmath, cryptography, certifi, js2py, beautifulsoup4, slixmpp, send2trash, pillow, colorlog }:

Please split this into multiple lines
