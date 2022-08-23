From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] stratis-cli: init at 3.2.0
Date: Tue, 23 Aug 2022 18:23:53 +0000
Message-ID: <186940.rc952976424@nixpkgs.nixlore.dev>
In-Reply-To: <186940.patch.91dee8a4562c@nixpkgs.nixlore.dev>
References: <186940@nixpkgs.nixlore.dev> <186940.patch.91dee8a4562c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186940#discussion_r952976424
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dbus-python-client-gen/default.nix b/pkgs/development/python-modules/dbus-python-client-gen/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    hash = "sha256-nSzxT65WHBVct5pGHmIAHJXftd0tKZeK/argN+V9xcs=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    into-dbus-python
> +    dbus-python
> +  ];
> +

It would be good to enforce testing by adding `ceckInputs = [ pytestCheckHook ]` and `pythonImprotsCheck = [ "..." ];` if possible
