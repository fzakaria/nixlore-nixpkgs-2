From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lighthouse: 3.5.1 -> 4.1.0
Date: Wed, 26 Apr 2023 21:33:41 +0000
Message-ID: <223585.rc1178420566@nixpkgs.nixlore.dev>
In-Reply-To: <223585.patch.63c3703dedfd@nixpkgs.nixlore.dev>
References: <223585@nixpkgs.nixlore.dev> <223585.patch.63c3703dedfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223585#discussion_r1178420566
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/lighthouse/default.nix b/pkgs/applications/blockchains/lighthouse/default.nix
> @@ -88,20 +106,23 @@ rustPlatform.buildRustPackage rec {
> [...]
>      "--exclude web3signer_tests"
>    ];
>  
>    # All of these tests require network access
>    checkFlags = [
>      "--skip service::tests::tests::test_dht_persistence"
>      "--skip time::test::test_reinsertion_updates_timeout"
> +

```suggestion
```
