From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dateparser: run tests
Date: Wed, 17 Mar 2021 18:40:01 +0000
Message-ID: <115843.rc596289810@nixpkgs.nixlore.dev>
In-Reply-To: <115843.rc595027498@nixpkgs.nixlore.dev>
References: <115843@nixpkgs.nixlore.dev> <115843.rc595027498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115843#discussion_r596289810
X-GitHub-Login: dotlambda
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

done
