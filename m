From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] echidna: 1.7.3 -> 2.0.2
Date: Thu, 08 Sep 2022 18:38:44 +0000
Message-ID: <190144.rc966303721@nixpkgs.nixlore.dev>
In-Reply-To: <190144.patch.6cabaded4ac0@nixpkgs.nixlore.dev>
References: <190144@nixpkgs.nixlore.dev> <190144.patch.6cabaded4ac0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190144#discussion_r966303721
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/echidna/default.nix b/pkgs/tools/security/echidna/default.nix
> @@ -1,54 +1,68 @@
> [...]
> +      description = "Ethereum smart contract fuzzer";
> +      homepage = "https://github.com/crytic/echidna";
> +      license = lib.licenses.agpl3Plus;
> +      maintainers = with lib.maintainers; [ arturcygan ];
> +      platforms = lib.platforms.unix;
> +      mainProgram = "echidna-test";
> +    };
> +in haskell.lib.compose.justStaticExecutables (

I think this should be moved back to `all-packages.nix`.
