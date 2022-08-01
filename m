From: "gytis-ivaskevicius" <gytis-ivaskevicius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Move most ocamlPackages to cmdLiner_1_1
Date: Mon, 01 Aug 2022 11:23:27 +0000
Message-ID: <184394.rc934420178@nixpkgs.nixlore.dev>
In-Reply-To: <184394.patch.fe92ebe994a5@nixpkgs.nixlore.dev>
References: <184394@nixpkgs.nixlore.dev> <184394.patch.fe92ebe994a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184394#discussion_r934420178
X-GitHub-Login: gytis-ivaskevicius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/git/mirage.nix b/pkgs/development/ocaml-modules/git/mirage.nix
> @@ -0,0 +1,33 @@
> [...]
> +    tls-mirage happy-eyeballs ca-certs-nss mirage-crypto ptime x509 tcpip
> +    domain-name fmt ipaddr lwt mirage-clock mirage-flow mirage-random
> +    mirage-time result rresult mimic mimic-happy-eyeballs hex
> +
> +  ];
> +
> +  propagatedBuildInputs = [
> +  ];

```suggestion
```
