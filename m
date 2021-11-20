From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] online-judge-tools: init at 11.5.1
Date: Sat, 20 Nov 2021 19:37:06 +0000
Message-ID: <146267.rc753706909@nixpkgs.nixlore.dev>
In-Reply-To: <146267@nixpkgs.nixlore.dev>
References: <146267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146267#discussion_r753706909
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/online-judge-tools/api-client.nix b/pkgs/development/python-modules/online-judge-tools/api-client.nix
> @@ -0,0 +1,41 @@
> [...]
> +    (substituteAll {
> +      src = ./api-client-fix-library-checker-problems-generate-py-deps.patch;
> +      pythonInterpreter = pythonEnv.interpreter;
> +    })
> +  ];
> +
> +  propagatedBuildInputs =
> +    [ appdirs beautifulsoup4 colorlog jsonschema lxml requests toml ];

```suggestion
  propagatedBuildInputs = [ appdirs beautifulsoup4 colorlog jsonschema lxml requests toml ];
```
