From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lighthouse: init at 3.1.2
Date: Mon, 19 Sep 2022 13:13:34 +0000
Message-ID: <189023.rc974232850@nixpkgs.nixlore.dev>
In-Reply-To: <189023.patch.59e3addfebc7@nixpkgs.nixlore.dev>
References: <189023@nixpkgs.nixlore.dev> <189023.patch.59e3addfebc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189023#discussion_r974232850
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/lighthouse/default.nix b/pkgs/applications/blockchains/lighthouse/default.nix
> @@ -0,0 +1,102 @@
> [...]
> +    "--workspace"
> +    "--exclude" "beacon_node"
> +    "--exclude" "http_api"
> +    "--exclude" "beacon_chain"
> +    "--exclude" "lighthouse"
> +    "--exclude" "lighthouse_network"
> +    "--exclude" "slashing_protection"
> +    "--exclude" "web3signer_tests"

```suggestion
    "--exclude beacon_node"
    "--exclude http_api"
    "--exclude beacon_chain"
    "--exclude lighthouse"
    "--exclude lighthouse_network"
    "--exclude slashing_protection"
    "--exclude web3signer_tests"
```
