From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] stratis-cli: init at 3.2.0
Date: Tue, 23 Aug 2022 18:24:33 +0000
Message-ID: <186940.rc952977021@nixpkgs.nixlore.dev>
In-Reply-To: <186940.patch.de6160d4ff40@nixpkgs.nixlore.dev>
References: <186940@nixpkgs.nixlore.dev> <186940.patch.de6160d4ff40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186940#discussion_r952977021
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/into-dbus-python/default.nix b/pkgs/development/python-modules/into-dbus-python/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-Z8e6oAvRMIisMjG4HcS5jSH1znGVc7pGpMITo5fXYVs=";
> +  };
> +
> +  propagatedBuildInputs = [ dbus-signature-pyparsing dbus-python ];
> +  checkInputs = [ hypothesis hs-dbus-signature ];
> +

It would be good to enforce testing by adding `ceckInputs = [ pytestCheckHook ]` and `pythonImprotsCheck = [ "..." ];` if possible
