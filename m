From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] git-privacy: init at 2.0.0
Date: Mon, 28 Sep 2020 18:50:26 +0000
Message-ID: <98773.rc496162635@nixpkgs.nixlore.dev>
In-Reply-To: <98773.patch.4645c08db1ca@nixpkgs.nixlore.dev>
References: <98773@nixpkgs.nixlore.dev> <98773.patch.4645c08db1ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98773#discussion_r496162635
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/git-filter-repo/default.nix b/pkgs/development/python-modules/git-filter-repo/default.nix
> @@ -0,0 +1,26 @@
> +{ lib, buildPythonPackage, fetchPypi, setuptools_scm, click }:
> +
> +buildPythonPackage rec {
> +  pname = "git-filter-repo";
> +  version = "2.28.0";

```suggestion
  version = "2.28.0";
  disabled = isPy27;
```
