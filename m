From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.swspotify: init at 1.2.1, swaglyrics: init at 1.2.2
Date: Mon, 24 Aug 2020 06:48:49 +0000
Message-ID: <96051.rc475376019@nixpkgs.nixlore.dev>
In-Reply-To: <96051.patch.05acbd367214@nixpkgs.nixlore.dev>
References: <96051@nixpkgs.nixlore.dev> <96051.patch.05acbd367214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96051#discussion_r475376019
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/swspotify/default.nix b/pkgs/development/python-modules/swspotify/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, lib, buildPythonPackage, fetchPypi, python3 }:

the individual packages also need to be passed as inputs.
```suggestion
{ stdenv, lib, buildPythonPackage, fetchPypi, reqests, flask-cors, dbus-python }:
```
