From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyunpack: init at 0.3
Date: Wed, 09 Aug 2023 08:15:33 +0000
Message-ID: <190968.rc1288120596@nixpkgs.nixlore.dev>
In-Reply-To: <190968.patch.2644f7e83c3e@nixpkgs.nixlore.dev>
References: <190968@nixpkgs.nixlore.dev> <190968.patch.2644f7e83c3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190968#discussion_r1288120596
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyunpack/default.nix b/pkgs/development/python-modules/pyunpack/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +, easyprocess
> +, entrypoint2
> +, patool
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pyunpack";
> +  version = "0.3";

```suggestion
  version = "0.3";
  format = "setuptools";
```
Would you please add `format`?
