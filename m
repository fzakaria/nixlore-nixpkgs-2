From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.mirage-crypto: 0.10.7 -> 0.11.0
Date: Mon, 06 Mar 2023 13:21:06 +0000
Message-ID: <219188.rc1126406049@nixpkgs.nixlore.dev>
In-Reply-To: <219188.patch.2e0b13ae0806@nixpkgs.nixlore.dev>
References: <219188@nixpkgs.nixlore.dev> <219188.patch.2e0b13ae0806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219188#discussion_r1126406049
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/dns/client-lwt.nix b/pkgs/development/ocaml-modules/dns/client-lwt.nix
> @@ -0,0 +1,32 @@
> [...]
> +    ca-certs
> +    ca-certs-nss
> +    happy-eyeballs
> +    tcpip
> +    tls-lwt
> +    mtime
> +    mirage-crypto-rng
> +  ];

```suggestion
  propagatedBuildInputs = [
    dns
    dns-client
    ipaddr
    lwt
    ca-certs
    happy-eyeballs
    tls-lwt
    mtime
    mirage-crypto-rng
  ];
```
