From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lighthouse: init at 3.1.2
Date: Mon, 19 Sep 2022 13:13:38 +0000
Message-ID: <189023.rc974232926@nixpkgs.nixlore.dev>
In-Reply-To: <189023.patch.59e3addfebc7@nixpkgs.nixlore.dev>
References: <189023@nixpkgs.nixlore.dev> <189023.patch.59e3addfebc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189023#discussion_r974232926
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/lighthouse/default.nix b/pkgs/applications/blockchains/lighthouse/default.nix
> @@ -0,0 +1,102 @@
> [...]
> +    hash = "sha256-aeTeHRT3QtxBRSNMCITIWmx89vGtox2OzSff8vZ+RYY=";
> +  };
> +
> +  LIGHTHOUSE_DEPOSIT_CONTRACT_SPEC_URL = "file://${depositContractSpec}";
> +  LIGHTHOUSE_DEPOSIT_CONTRACT_TESTNET_URL = "file://${testnetDepositContractSpec}";
> +
> +  cargoBuildFlags = [
> +    "--package" "lighthouse"

```suggestion
    "--package lighthouse"
```
