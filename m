From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.googlemaps: init at 4.4.2
Date: Fri, 23 Oct 2020 11:29:47 +0000
Message-ID: <100027.rc510818839@nixpkgs.nixlore.dev>
In-Reply-To: <100027.patch.1e3f24f5f44c@nixpkgs.nixlore.dev>
References: <100027@nixpkgs.nixlore.dev> <100027.patch.1e3f24f5f44c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100027#discussion_r510818839
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/googlemaps/default.nix b/pkgs/development/python-modules/googlemaps/default.nix
> @@ -0,0 +1,34 @@
> +{ stdenv, buildPythonPackage, fetchFromGitHub

`isPy27` is not included by default.
```suggestion
{ stdenv, buildPythonPackage, fetchFromGitHub, isPy27
```
