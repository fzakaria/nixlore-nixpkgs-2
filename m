From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] stratis-cli: init at 3.2.0
Date: Tue, 23 Aug 2022 18:24:18 +0000
Message-ID: <186940.rc952976785@nixpkgs.nixlore.dev>
In-Reply-To: <186940.patch.096aba38647c@nixpkgs.nixlore.dev>
References: <186940@nixpkgs.nixlore.dev> <186940.patch.096aba38647c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186940#discussion_r952976785
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hs-dbus-signature/default.nix b/pkgs/development/python-modules/hs-dbus-signature/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-NNnTcSX+K8zU+sj1QBd13h7aEXN9VqltJMNWCuhgZ6I=";
> +  };
> +
> +  checkInputs = [ hypothesis ];
> +

It would be good to enforce testing by adding `ceckInputs = [ pytestCheckHook ]` and `pythonImprotsCheck = [ "..." ];` if possible
