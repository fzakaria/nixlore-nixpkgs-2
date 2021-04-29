From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.sanic: 21.3.2 -> 21.3.4; fix tests
Date: Thu, 29 Apr 2021 23:33:58 +0000
Message-ID: <120881.rc623490788@nixpkgs.nixlore.dev>
In-Reply-To: <120881.patch.bd815d212198@nixpkgs.nixlore.dev>
References: <120881@nixpkgs.nixlore.dev> <120881.patch.bd815d212198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120881#discussion_r623490788
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sanic/default.nix b/pkgs/development/python-modules/sanic/default.nix
> @@ -45,8 +48,8 @@ buildPythonPackage rec {
>  
>    meta = with lib; {
>      description = "A microframework based on uvloop, httptools, and learnings of flask";
> -    homepage = "https://github.com/channelcat/sanic/";
> +    homepage = "https://github.com/sanic-org/sanic/";
>      license = licenses.mit;
> -    maintainers = [ maintainers.costrouc ];
> +    maintainers = [ maintainers.costrouc maintainers.AluisioASG ];

```suggestion
    maintainers = with maintainers; [ costrouc AluisioASG ];
```
