From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.jaeger-client: init 4.6.1
Date: Fri, 22 Oct 2021 11:28:30 +0000
Message-ID: <139316.rc734458001@nixpkgs.nixlore.dev>
In-Reply-To: <139316.patch.967d7610a060@nixpkgs.nixlore.dev>
References: <139316@nixpkgs.nixlore.dev> <139316.patch.967d7610a060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139316#discussion_r734458001
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaeger-client/default.nix b/pkgs/development/python-modules/jaeger-client/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  propagatedBuildInputs = [
> +    threadloop
> +    thrift
> +    tornado
> +    opentracing
> +  ];
> +
> +  # FIXME: Missing dependencies: flake8-quotes, tchannel, opentracing_instrumentation

```suggestion
  # FIXME: Missing dependencies: tchannel, opentracing_instrumentation
```
