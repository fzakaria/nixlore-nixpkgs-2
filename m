From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rsinstrument: init at 1.53.1
Date: Thu, 08 Jun 2023 06:43:26 +0000
Message-ID: <236290.rc1222527498@nixpkgs.nixlore.dev>
In-Reply-To: <236290.patch.12f0bb51db96@nixpkgs.nixlore.dev>
References: <236290@nixpkgs.nixlore.dev> <236290.patch.12f0bb51db96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236290#discussion_r1222527498
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rsinstrument/default.nix b/pkgs/development/python-modules/rsinstrument/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  pythonImportsCheck = [ "RsInstrument" ];
> +
> +  doCheck = false; # package contains no tests
> +
> +  meta = {
> +    description = "Provides a convenient way of communicating with R&S instruments.";
> +    homepage = "https://rsinstrument.readthedocs.io/en/latest/";

As far as I know will the users be redirected to the latest version of the documentation.

```suggestion
    homepage = "https://rsinstrument.readthedocs.io/";
```
