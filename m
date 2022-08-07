From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lighthouse: init at 2.5.1
Date: Sun, 07 Aug 2022 05:53:36 +0000
Message-ID: <185503.rc939611500@nixpkgs.nixlore.dev>
In-Reply-To: <185503.rc939610955@nixpkgs.nixlore.dev>
References: <185503@nixpkgs.nixlore.dev> <185503.rc939610955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185503#discussion_r939611500
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/lighthouse/default.nix b/pkgs/applications/blockchains/lighthouse/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +  LIGHTHOUSE_DEPOSIT_CONTRACT_SPEC_URL = "file://${safe_contracts_file}";
> +  LIGHTHOUSE_DEPOSIT_CONTRACT_TESTNET_URL = "file://${unsafe_contracts_file}";
> +  meta = with lib; {
> +    description = "An open-source Ethereum consensus client, written in Rust and maintained by Sigma Prime.";
> +    homepage = "https://github.com/sigp/lighthouse";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ pmw ];
> +  };

Also, it would be nice if the description could be shortened, and it does not need to end with a period.
