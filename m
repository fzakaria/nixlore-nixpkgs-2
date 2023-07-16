From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ebpf-verifier: init at 2023-07-15
Date: Sun, 16 Jul 2023 13:31:50 +0000
Message-ID: <243651.rc1264685576@nixpkgs.nixlore.dev>
In-Reply-To: <243651.patch.94fbc5b695c5@nixpkgs.nixlore.dev>
References: <243651@nixpkgs.nixlore.dev> <243651.patch.94fbc5b695c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243651#discussion_r1264685576
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ebpf-verifier/default.nix b/pkgs/tools/networking/ebpf-verifier/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +        repo = "Catch2";
> +        rev = "ac93f1943762f6fc92f0dc5bac0d720a33a27530";
> +        hash = "sha256-2N+PJEfU3A2HY4AARR+PHiENTSlvzlJoObDARDJl15A=";
> +      };
> +    })
> +  ];
> +
> +  nativeBuildInputs = [ pkg-config cmake ];

```suggestion
  nativeBuildInputs = [ 
    cmake
    pkg-config 
 ];
```
