From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dateparser: run tests
Date: Tue, 16 Mar 2021 10:12:08 +0000
Message-ID: <115843.rc595027498@nixpkgs.nixlore.dev>
In-Reply-To: <115843.patch.798a02e46ab6@nixpkgs.nixlore.dev>
References: <115843@nixpkgs.nixlore.dev> <115843.patch.798a02e46ab6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115843#discussion_r595027498
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dateparser/default.nix b/pkgs/development/python-modules/dateparser/default.nix
> @@ -1,61 +1,54 @@
> [...]
> +  checkInputs = [
> +    parameterized
> +    pytestCheckHook
> +    GitPython
> +    ruamel_yaml
> +  ];
> +
> +  pytestFlagsArray = [ "tests" ];

```suggestion
```
This should be detected automatically.
