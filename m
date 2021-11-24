From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] curl: update build configuration
Date: Wed, 24 Nov 2021 22:59:02 +0000
Message-ID: <145610.rc756469222@nixpkgs.nixlore.dev>
In-Reply-To: <145610.r815431247@nixpkgs.nixlore.dev>
References: <145610@nixpkgs.nixlore.dev> <145610.r815431247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145610#discussion_r756469222
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ngtcp2/default.nix b/pkgs/development/libraries/ngtcp2/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    owner = "${pname}";
> +    repo = "${pname}";
> +    rev = "7039808c044152c14b44046468bd16249b4d7048";
> +    sha256 = "1cjsky24f6fazw9b1r6w9cgp09vi8wp99sv76gg2b1r8ic3hgq23";
> +  };
> +
> +  nativeBuildInputs = [ autoreconfHook pkg-config cunit file ];
> +  buildInputs = [ jemalloc libev nghttp3.dev quictls.dev ];

```suggestion
  buildInputs = [ jemalloc libev nghttp3 quictls ];
```
Those should be chosen automatically.
