From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] enochecker-test: init at 0.9.0
Date: Wed, 14 Jun 2023 16:03:17 +0000
Message-ID: <237770.rc1229858979@nixpkgs.nixlore.dev>
In-Reply-To: <237770.r1479832315@nixpkgs.nixlore.dev>
References: <237770@nixpkgs.nixlore.dev> <237770.r1479832315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237770#discussion_r1229858979
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/enochecker_core/default.nix b/pkgs/development/python-modules/enochecker_core/default.nix
> @@ -0,0 +1,24 @@
> +{ lib
> +, buildPythonPackage
> +, fetchPypi
> +, pythonOlder
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "enochecker_core";

```suggestion
  pname = "enochecker-core";
```
`pname` should be normalized according to [PEP 0503](https://www.python.org/dev/peps/pep-0503/#normalized-names).
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#contributing-guidelines-contributing-guidelines
