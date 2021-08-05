From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] echidna: init at 1.7.2
Date: Thu, 05 Aug 2021 07:35:38 +0000
Message-ID: <106919.rc683204097@nixpkgs.nixlore.dev>
In-Reply-To: <106919.patch.af3e9c79eb9e@nixpkgs.nixlore.dev>
References: <106919@nixpkgs.nixlore.dev> <106919.patch.af3e9c79eb9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106919#discussion_r683204097
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/echidna/default.nix b/pkgs/tools/security/echidna/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  doHaddock = false;
> +  # tests depend on a specific version of solc
> +  doCheck = false;
> +
> +  description = "Ethereum smart contract fuzzer";
> +  homepage = "https://github.com/crytic/echidna";
> +  maintainers = with lib.maintainers; [ arturcygan ];
> +  platforms = lib.platforms.unix;

```suggestion
  doHaddock = false;
  # tests depend on a specific version of solc
  doCheck = false;

  description = "Ethereum smart contract fuzzer";
  homepage = "https://github.com/crytic/echidna";
  license = lib.licenses.agpl3Plus;
  maintainers = with lib.maintainers; [ arturcygan ];
  platforms = lib.platforms.unix;
```
