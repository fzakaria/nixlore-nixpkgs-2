From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.webargs: init at 6.1.0
Date: Wed, 09 Jun 2021 10:48:48 +0000
Message-ID: <91703.rc648186744@nixpkgs.nixlore.dev>
In-Reply-To: <91703.patch.bd223b0dbdbe@nixpkgs.nixlore.dev>
References: <91703@nixpkgs.nixlore.dev> <91703.patch.bd223b0dbdbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91703#discussion_r648186744
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/webtest-aiohttp/default.nix b/pkgs/development/python-modules/webtest-aiohttp/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  '';
> +
> +  propagatedBuildInputs = [ webtest ];
> +  checkInputs = [ invoke flake8 aiohttp pytest pytest-aiohttp ];
> +
> +  meta = with lib; {
> +    description =
> +      "Provides integration of WebTest with aiohttp.web applications";

```suggestion
    description = "Provides integration of WebTest with aiohttp.web applications";
```
