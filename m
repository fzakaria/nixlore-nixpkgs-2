From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aptos: init at unstable-2022-08-26
Date: Mon, 29 Aug 2022 19:38:20 +0000
Message-ID: <188850.rc957726822@nixpkgs.nixlore.dev>
In-Reply-To: <188850.patch.85200fa38b22@nixpkgs.nixlore.dev>
References: <188850@nixpkgs.nixlore.dev> <188850.patch.85200fa38b22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188850#discussion_r957726822
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/aptos/default.nix b/pkgs/applications/blockchains/aptos/default.nix
> @@ -0,0 +1,132 @@
> [...]
> +      rustPlatform.buildRustPackage rec {
> +        inherit pname cargoBuildFlags version cargoSha256;
> +        verifyCargoDeps = true;
> +
> +        src = fetchFromGitHub {
> +          inherit rev sha256;
> +          owner = "aptos-labs";
> +          repo = "aptos-core";

```suggestion
          owner = "aptos-labs";
          repo = "aptos-core";
          # https://github.com/aptos-labs/aptos-core/tree/devnet
          rev = "8399cd1c7b9662d3a6a09c28363c5f66f0839c41";
          sha256 = "sha256-XBBX58V+Z+p5ajLwCMlpFGLwe+HEBmyLwqIpDcIq8xU=";
```
