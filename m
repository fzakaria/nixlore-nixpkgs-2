From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] stratis-cli: init at 3.2.0
Date: Tue, 23 Aug 2022 18:24:07 +0000
Message-ID: <186940.rc952976628@nixpkgs.nixlore.dev>
In-Reply-To: <186940.patch.dc168de323e6@nixpkgs.nixlore.dev>
References: <186940@nixpkgs.nixlore.dev> <186940.patch.dc168de323e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186940#discussion_r952976628
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dbus-signature-pyparsing/default.nix b/pkgs/development/python-modules/dbus-signature-pyparsing/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-IXyepfq7pLTRkTolKWsKGrYDoxukVC9JTrxS9xV7s2I=";
> +  };
> +
> +  propagatedBuildInputs = [ pyparsing ];
> +  checkInputs = [ hypothesis hs-dbus-signature ];
> +

It would be good to enforce testing by adding `ceckInputs = [ pytestCheckHook ]` and `pythonImprotsCheck = [ "..." ];` if possible
