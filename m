From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: add ofek
Date: Mon, 07 Mar 2022 10:10:55 +0000
Message-ID: <163088.rc820556084@nixpkgs.nixlore.dev>
In-Reply-To: <163088@nixpkgs.nixlore.dev>
References: <163088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163088#discussion_r820556084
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

Why? The project has tests https://github.com/ofek/hatch/tree/master/tests and missing pythonImportsCheck.
