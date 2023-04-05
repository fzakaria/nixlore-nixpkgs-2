From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trurl: init at 0.3
Date: Wed, 05 Apr 2023 20:09:52 +0000
Message-ID: <224526.rc1158962935@nixpkgs.nixlore.dev>
In-Reply-To: <224526.patch.453c8f415789@nixpkgs.nixlore.dev>
References: <224526@nixpkgs.nixlore.dev> <224526.patch.453c8f415789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224526#discussion_r1158962935
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/trurl/default.nix b/pkgs/tools/networking/trurl/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    sha256 = "sha256-rUYw5LOHTfjVseODxsW4GhH67SSIpY03l1Gp3ke+xX0=";
> +  };
> +
> +  separateDebugInfo = stdenv.isLinux;
> +
> +  enableParallelBuilding = true;
> +
> +  propagatedBuildInputs = [ curl ];

```suggestion
  buildInputs = [ curl ];
```
we don't need to propagate curl.dev.
