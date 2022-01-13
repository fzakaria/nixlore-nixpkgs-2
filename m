From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.bpycv: init at 0.2.43
Date: Thu, 13 Jan 2022 13:04:02 +0000
Message-ID: <153896.rc783937580@nixpkgs.nixlore.dev>
In-Reply-To: <153896.patch.86d2d4b0adbe@nixpkgs.nixlore.dev>
References: <153896@nixpkgs.nixlore.dev> <153896.patch.86d2d4b0adbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153896#discussion_r783937580
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zcs/default.nix b/pkgs/development/python-modules/zcs/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  propagatedBuildInputs = [ yacs ];
> +
> +  pythonImportsCheck = [ "zcs" ];
> +
> +  checkInputs = [ boxx ];
> +  checkPhase = ''
> +    python test/test_zcs.py

```suggestion
    ${python.interpreter} test/test_zcs.py
```
