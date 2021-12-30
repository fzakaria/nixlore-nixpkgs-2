From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.datafusion: init at 0.4.0
Date: Thu, 30 Dec 2021 23:57:44 +0000
Message-ID: <152763.rc776894404@nixpkgs.nixlore.dev>
In-Reply-To: <152763.patch.114f62060dbf@nixpkgs.nixlore.dev>
References: <152763@nixpkgs.nixlore.dev> <152763.patch.114f62060dbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152763#discussion_r776894404
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datafusion/default.nix b/pkgs/development/python-modules/datafusion/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +  checkInputs = [ pytest ];
> +  pythonImportsCheck = [ "datafusion" ];
> +
> +  checkPhase = ''
> +    runHook preCheck
> +    pytest --pyargs "${pname}"
> +    runHook postCheck
> +  '';

```suggestion
```
