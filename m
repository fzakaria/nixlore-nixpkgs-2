From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: first-class PROXY protocol support
Date: Sun, 19 Mar 2023 19:51:48 +0000
Message-ID: <213510.rc1141458687@nixpkgs.nixlore.dev>
In-Reply-To: <213510.patch.69bb0f94dee2@nixpkgs.nixlore.dev>
References: <213510@nixpkgs.nixlore.dev> <213510.patch.69bb0f94dee2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213510#discussion_r1141458687
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nginx-proxyprotocol/default.nix b/nixos/tests/nginx-proxyprotocol/default.nix
> @@ -0,0 +1,139 @@
> [...]
> +      networking.extraHosts = ''
> +        127.0.0.5 proxy.test.nix
> +        127.0.0.5 noproxy.test.nix
> +        127.0.0.3 direct-nossl.test.nix
> +        127.0.0.4 unsecure-nossl.test.nix
> +        127.0.0.2 direct-noproxy.test.nix
> +        127.0.0.1 direct-proxy.test.nix
> +        '';

```suggestion
      '';
```
