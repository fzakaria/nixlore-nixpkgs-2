From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.orange3: init at 3.35.0
Date: Sun, 09 Jul 2023 00:11:13 +0000
Message-ID: <241537.rc1257389139@nixpkgs.nixlore.dev>
In-Reply-To: <241537.patch.67effe018b80@nixpkgs.nixlore.dev>
References: <241537@nixpkgs.nixlore.dev> <241537.patch.67effe018b80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241537#discussion_r1257389139
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opentsne/default.nix b/pkgs/development/python-modules/opentsne/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +, scipy
> +, scikit-learn
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "openTSNE";
> +  version = "0.6.2";
> +

```suggestion
  format = "pyproject";
  
```
