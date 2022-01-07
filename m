From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.bpycv: init at 0.2.43
Date: Fri, 07 Jan 2022 21:53:54 +0000
Message-ID: <153896.rc780550375@nixpkgs.nixlore.dev>
In-Reply-To: <153896.patch.424073c2cd43@nixpkgs.nixlore.dev>
References: <153896@nixpkgs.nixlore.dev> <153896.patch.424073c2cd43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153896#discussion_r780550375
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bbox/default.nix b/pkgs/development/python-modules/bbox/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +, fetchPypi
> +, pyquaternion
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "bbox";
> +  version = "0.9.2";
> +

See https://github.com/varunagrawal/bbox/blob/master/pyproject.toml#L9

```suggestion
  version = "0.9.2";

  disabled = pythonOlder "3.6";
```
