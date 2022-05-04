From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.hy: 1.0a3 -> 1.0a4; hy: replace it with python3Packages.hy; hyrule: init at 0.1
Date: Wed, 04 May 2022 22:57:06 +0000
Message-ID: <171432.rc865447286@nixpkgs.nixlore.dev>
In-Reply-To: <171432.patch.821027934e64@nixpkgs.nixlore.dev>
References: <171432@nixpkgs.nixlore.dev> <171432.patch.821027934e64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171432#discussion_r865447286
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hyrule/default.nix b/pkgs/development/python-modules/hyrule/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +, pytestCheckHook
> +, pythonOlder
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "hyrule";
> +  version = "0.1";
> +

```suggestion
format = "setuptools";

```

Same as from above
