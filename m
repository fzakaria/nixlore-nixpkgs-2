From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Add opentelemetry packages to python3Packages
Date: Tue, 16 May 2023 12:06:29 +0000
Message-ID: <227333.rc1195062576@nixpkgs.nixlore.dev>
In-Reply-To: <227333.patch.a1e5c9322fdc@nixpkgs.nixlore.dev>
References: <227333@nixpkgs.nixlore.dev> <227333.patch.a1e5c9322fdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227333#discussion_r1195062576
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opentelemetry-exporter-prometheus/default.nix b/pkgs/development/python-modules/opentelemetry-exporter-prometheus/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  format = "pyproject";
> +
> +  nativeBuildInputs = [ hatchling ];
> +  propagatedBuildInputs = [
> +    opentelemetry-api
> +    opentelemetry-sdk
> +    prometheus_client

```suggestion
    prometheus-client
```
