From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ocamlPackages.tezos-*: 8.3 -> 10.2
Date: Fri, 08 Oct 2021 20:39:46 +0000
Message-ID: <134424.rc725288806@nixpkgs.nixlore.dev>
In-Reply-To: <134424.patch.5f3b53c41da3@nixpkgs.nixlore.dev>
References: <134424@nixpkgs.nixlore.dev> <134424.patch.5f3b53c41da3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134424#discussion_r725288806
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/lwt-exit/default.nix b/pkgs/development/ocaml-modules/lwt-exit/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    owner = "nomadic-labs";
> +    repo = pname;
> +    rev = "${version}";
> +    sha256 = "1k763bmj1asj9ijar39rh3h1d59rckmsf21h2y8966lgglsf42bd";
> +  };
> +
> +  useDune2 = true;
> +

```suggestion

  minimalOCamlVersion = "4.08";
  
```
