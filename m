From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: add ofek
Date: Mon, 07 Mar 2022 11:31:01 +0000
Message-ID: <163088.rc820618468@nixpkgs.nixlore.dev>
In-Reply-To: <163088.rc820556084@nixpkgs.nixlore.dev>
References: <163088@nixpkgs.nixlore.dev> <163088.rc820556084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163088#discussion_r820618468
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hatchling/default.nix b/pkgs/development/python-modules/hatchling/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    tomli
> +  ] ++ lib.optionals (pythonOlder "3.8") [
> +    importlib-metadata
> +  ];
> +
> +  pythonImportsCheck = [ "hatchling.build" ];
> +
> +  doCheck = false;

Ah, it tries to install things into a virtualenv.
