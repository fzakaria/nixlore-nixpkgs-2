From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.deal: init at 4.23.3
Date: Thu, 19 May 2022 17:01:10 +0000
Message-ID: <173141.rc877306249@nixpkgs.nixlore.dev>
In-Reply-To: <173141.patch.99601311778a@nixpkgs.nixlore.dev>
References: <173141@nixpkgs.nixlore.dev> <173141.patch.99601311778a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173141#discussion_r877306249
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyschemes/default.nix b/pkgs/development/python-modules/pyschemes/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  pythonImportsCheck = [ "pyschemes" ];
> +
> +  meta = with lib; {
> +    description = "A library for validating data structures in Python";
> +    homepage = "https://github.com/spy16/pyschemes";
> +    license = licenses.wtfpl;
> +    maintainers = with maintainers; [ gador ];
> +    broken = python.isPy310;

```suggestion
```
