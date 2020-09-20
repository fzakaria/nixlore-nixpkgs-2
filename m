From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.mohawk: init at 1.1.0
Date: Sun, 20 Sep 2020 23:18:52 +0000
Message-ID: <98336.rc491746809@nixpkgs.nixlore.dev>
In-Reply-To: <98336.patch.b072de417f8b@nixpkgs.nixlore.dev>
References: <98336@nixpkgs.nixlore.dev> <98336.patch.b072de417f8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98336#discussion_r491746809
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mohawk/default.nix b/pkgs/development/python-modules/mohawk/default.nix
> @@ -0,0 +1,26 @@
> +{ lib, buildPythonPackage, fetchPypi, python, mock, nose, pytest, six }:

personal preference to separate inputs from expression
```suggestion
{ lib, buildPythonPackage, fetchPypi, python, mock, nose, pytest, six }:

```
