From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ytmdl: init at 2021.05.26
Date: Wed, 16 Jun 2021 16:43:09 +0000
Message-ID: <127000.rc652865174@nixpkgs.nixlore.dev>
In-Reply-To: <127000.patch.4c7a1acd2a83@nixpkgs.nixlore.dev>
References: <127000@nixpkgs.nixlore.dev> <127000.patch.4c7a1acd2a83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127000#discussion_r652865174
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/downloader-cli/default.nix b/pkgs/development/python-modules/downloader-cli/default.nix
> @@ -0,0 +1,21 @@
> +{ lib, buildPythonPackage, fetchFromGitHub, urllib3 }:
> +buildPythonPackage rec {

```suggestion
{ lib, buildPythonPackage, fetchFromGitHub, urllib3 }:

buildPythonPackage rec {
```
