From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.catboost: 1.0.5 -> 1.2.2; build with cmake
Date: Tue, 11 Jul 2023 15:24:25 +0000
Message-ID: <235226.rc1259904591@nixpkgs.nixlore.dev>
In-Reply-To: <235226.patch.fc84d025c6c6@nixpkgs.nixlore.dev>
References: <235226@nixpkgs.nixlore.dev> <235226.patch.fc84d025c6c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235226#discussion_r1259904591
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/catboost/default.nix b/pkgs/development/python-modules/catboost/default.nix
> @@ -1,64 +1,63 @@
> [...]
> -    homepage = "https://catboost.ai";
> -    maintainers = with maintainers; [ PlushBeaver ];
> -    # _catboost.pyx.cpp:226822:19: error: use of undeclared identifier '_PyGen_Send'
> -    broken = withCuda;
> -  };
> +  meta =
> +    catboost.meta
> +    // {

```suggestion
  meta = catboost.meta // {
```
