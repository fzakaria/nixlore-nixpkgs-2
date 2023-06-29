From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.thorlabspm100: init at 1.2.2
Date: Thu, 29 Jun 2023 09:20:55 +0000
Message-ID: <240501.rc1246367519@nixpkgs.nixlore.dev>
In-Reply-To: <240501.patch.067aec55893b@nixpkgs.nixlore.dev>
References: <240501@nixpkgs.nixlore.dev> <240501.patch.067aec55893b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240501#discussion_r1246367519
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/thorlabspm100/default.nix b/pkgs/development/python-modules/thorlabspm100/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +, pytestCheckHook
> +, pytest-runner
> +, setuptools-scm
> +}:
> +
> +buildPythonPackage rec {
> +  version = "1.2.2";
> +  pname = "ThorlabsPM100";

```suggestion
  pname = "thorlabspm100";
```
`pname` should be normalized according to [PEP 0503](https://www.python.org/dev/peps/pep-0503/#normalized-names).
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#contributing-contributing
