From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.troposphere: init at 4.1.0
Date: Fri, 18 Nov 2022 20:59:04 +0000
Message-ID: <201803.rc1026874513@nixpkgs.nixlore.dev>
In-Reply-To: <201803.patch.7adb96221689@nixpkgs.nixlore.dev>
References: <201803@nixpkgs.nixlore.dev> <201803.patch.7adb96221689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201803#discussion_r1026874513
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/troposphere/default.nix b/pkgs/development/python-modules/troposphere/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +, typing-extensions
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "troposphere";
> +  version = "4.1.0";
> +
> +  disabled = pythonOlder "3.6";

```suggestion
  disabled = pythonOlder "3.7";
```
https://github.com/cloudtools/troposphere/blob/4.1.0/setup.cfg#L43
