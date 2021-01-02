From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catboost: init at 0.24.4
Date: Sat, 02 Jan 2021 03:06:21 +0000
Message-ID: <108186.rc550835952@nixpkgs.nixlore.dev>
In-Reply-To: <108186.patch.ef19c4d18174@nixpkgs.nixlore.dev>
References: <108186@nixpkgs.nixlore.dev> <108186.patch.ef19c4d18174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108186#discussion_r550835952
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/catboost/default.nix b/pkgs/development/python-modules/catboost/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +      A fast, scalable, high performance Gradient Boosting on Decision Trees
> +      library, used for ranking, classification, regression and other machine
> +      learning tasks for Python, R, Java, C++. Supports computation on CPU and GPU.
> +    '';
> +    license = lib.licenses.asl20;
> +    platforms = [ "x86_64-linux" ];
> +    homepage = "https://catboost.ai";
> +    maintainers = [ lib.maintainers.PlushBeaver ];

```suggestion
    license = licenses.asl20;
    platforms = [ "x86_64-linux" ];
    homepage = "https://catboost.ai";
    maintainers = with maintainers; [ PlushBeaver ];
```
