From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libroadrunner: init at 2.2.0
Date: Fri, 22 Apr 2022 09:08:33 +0000
Message-ID: <167701.rc855957959@nixpkgs.nixlore.dev>
In-Reply-To: <167701.patch.5844929ea309@nixpkgs.nixlore.dev>
References: <167701@nixpkgs.nixlore.dev> <167701.patch.5844929ea309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167701#discussion_r855957959
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libroadrunner/default.nix b/pkgs/development/libraries/libroadrunner/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +      homepage = "https://libroadrunner.org/";
> +      platforms = lib.platforms.unix;
> +      maintainers = with lib.maintainers; [ Scriptkiddi ];
> +    };
> +  };
> +
> +
> +  roadrunner-python = python3.pkgs.buildPythonPackage rec {

```suggestion
  roadrunner-python = python3.pkgs.buildPythonPackage rec {
```
are there tests we can execute for python? Regardless of that a pythonImportsCheck should be added.
