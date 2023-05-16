From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Add opentelemetry packages to python3Packages
Date: Tue, 16 May 2023 12:12:58 +0000
Message-ID: <227333.rc1195071325@nixpkgs.nixlore.dev>
In-Reply-To: <227333.patch.c242976296f0@nixpkgs.nixlore.dev>
References: <227333@nixpkgs.nixlore.dev> <227333.patch.c242976296f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227333#discussion_r1195071325
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-wsgi/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-wsgi/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    pytestCheckHook
> +  ];
> +
> +  pythonImportsCheck = [ "opentelemetry.instrumentation.wsgi" ];
> +
> +  meta = with lib; {
> +    homepage =
> +      "https://github.com/open-telemetry/opentelemetry-python-contrib/blob/main/instrumentation/opentelemetry-instrumentation-wsgi";

```suggestion
    homepage = "https://github.com/open-telemetry/opentelemetry-python-contrib/blob/main/instrumentation/opentelemetry-instrumentation-wsgi";
```
