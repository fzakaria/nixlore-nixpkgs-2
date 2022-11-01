From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.niaaml: init at 1.1.11
Date: Tue, 01 Nov 2022 21:56:32 +0000
Message-ID: <196752.rc1010939240@nixpkgs.nixlore.dev>
In-Reply-To: <196752.patch.5ec9a5a16f11@nixpkgs.nixlore.dev>
References: <196752@nixpkgs.nixlore.dev> <196752.patch.5ec9a5a16f11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196752#discussion_r1010939240
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/niaaml/default.nix b/pkgs/development/python-modules/niaaml/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +, toml-adapt
> +, pytestCheckHook
> +, pythonOlder
> +}:
> +
> +buildPythonPackage rec {
> +  version = "1.1.11";
> +  pname = "NiaAML";

```suggestion
  pname = "niaaml";
  version = "1.1.11";
```
