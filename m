From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coconut: init at 1.4.3
Date: Wed, 04 Nov 2020 17:14:53 +0000
Message-ID: <102675.rc517503119@nixpkgs.nixlore.dev>
In-Reply-To: <102675.patch.cd2cd7469582@nixpkgs.nixlore.dev>
References: <102675@nixpkgs.nixlore.dev> <102675.patch.cd2cd7469582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102675#discussion_r517503119
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cpyparsing/default.nix b/pkgs/development/python-modules/cpyparsing/default.nix
> @@ -0,0 +1,24 @@
> +{lib, buildPythonPackage, fetchFromGitHub, cython}:

```suggestion
{ lib, buildPythonPackage, fetchFromGitHub, cython, python }:
```
