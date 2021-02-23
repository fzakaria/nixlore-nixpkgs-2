From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] trafficserver: init at 9.0.0
Date: Tue, 23 Feb 2021 14:27:40 +0000
Message-ID: <114116.rc581080288@nixpkgs.nixlore.dev>
In-Reply-To: <114116.patch.4b5941de625e@nixpkgs.nixlore.dev>
References: <114116@nixpkgs.nixlore.dev> <114116.patch.4b5941de625e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114116#discussion_r581080288
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/trafficserver/default.nix b/pkgs/servers/trafficserver/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    description = "A fast, scalable and extensible HTTP/1.1 and HTTP/2 compliant caching proxy server";
> +    longDescription = ''
> +      Traffic Server is a high-performance building block for cloud services.
> +      It's more than just a caching proxy server; it also has support for
> +      plugins to build large scale web applications.
> +    '';
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ "joaquinito2051" ];

```suggestion
    maintainers = with maintainers; [ joaquinito2051 ];
```
You need to add yourself to `maintainers/maintainer-list.nix`.
