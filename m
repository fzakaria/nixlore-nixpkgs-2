From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.csv2md: init at 1.1.1
Date: Fri, 29 Dec 2023 09:32:05 +0000
Message-ID: <236913.rc1438114588@nixpkgs.nixlore.dev>
In-Reply-To: <236913.patch.a6b892a57537@nixpkgs.nixlore.dev>
References: <236913@nixpkgs.nixlore.dev> <236913.patch.a6b892a57537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236913#discussion_r1438114588
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/csv2md/default.nix b/pkgs/development/python-modules/csv2md/default.nix
> @@ -0,0 +1,24 @@
> +{ lib
> +, buildPythonPackage
> +, fetchFromGitHub
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "csv2md";
> +  version = "1.1.1";

```suggestion
  version = "1.1.1";
  pyproject = true;
```
Could you please set `pyproject = true`?
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters
