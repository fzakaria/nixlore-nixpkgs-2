From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.markdown2: 2.3.6 -> 2.4.0
Date: Wed, 03 Feb 2021 18:31:44 +0000
Message-ID: <111676.rc569649299@nixpkgs.nixlore.dev>
In-Reply-To: <111676.patch.4de5194950dd@nixpkgs.nixlore.dev>
References: <111676@nixpkgs.nixlore.dev> <111676.patch.4de5194950dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111676#discussion_r569649299
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/markdown2/default.nix b/pkgs/development/python-modules/markdown2/default.nix
> @@ -1,15 +1,23 @@
> -{ lib, buildPythonPackage, fetchPypi }:
> +{ lib, buildPythonPackage, fetchFromGitHub, pygments }:

```suggestion
{ lib, buildPythonPackage, fetchFromGitHub, python, pygments }:
```
