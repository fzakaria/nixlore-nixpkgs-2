From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fit-trackee: init at 0.7.15
Date: Thu, 14 Sep 2023 16:59:03 +0000
Message-ID: <227869.rc1326275216@nixpkgs.nixlore.dev>
In-Reply-To: <227869.patch.9cf05b5d6b96@nixpkgs.nixlore.dev>
References: <227869@nixpkgs.nixlore.dev> <227869.patch.9cf05b5d6b96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227869#discussion_r1326275216
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/watchdog-gevent/default.nix b/pkgs/development/python-modules/watchdog-gevent/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    repo = "watchdog_gevent";
> +    rev = "v${version}";
> +    hash = "sha256-FESm3fNuLmOg2ilI/x8U9LuAimHLnahcTHYzW/nzOVY=";
> +  };
> +
> +  propagatedBuildInputs = [ watchdog gevent ];
> +
> +  nativeCheckInputs = [ pytestCheckHook pytest-cov ];

```suggestion
  nativeCheckInputs = [ pytestCheckHook ];
```
please patch out that we need pytest-cov
