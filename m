From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Opentelemetry additions
Date: Mon, 24 Jul 2023 14:23:20 +0000
Message-ID: <245028.rc1272338650@nixpkgs.nixlore.dev>
In-Reply-To: <245028.rc1272221639@nixpkgs.nixlore.dev>
References: <245028@nixpkgs.nixlore.dev> <245028.rc1272221639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245028#discussion_r1272338650
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-aiohttp-client/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-aiohttp-client/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  propagatedBuildInputs = [
> +    opentelemetry-api
> +    opentelemetry-instrumentation
> +    opentelemetry-semantic-conventions
> +    opentelemetry-util-http
> +    wrapt
> +    aiohttp
> +  ];

aiohttp is actually not an optional dependency and is required to pass the pythonImportsCheck. I'll add it there as well.
