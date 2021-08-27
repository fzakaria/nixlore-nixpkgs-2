From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] chia: 1.2.3 -> 1.2.6
Date: Fri, 27 Aug 2021 10:15:59 +0000
Message-ID: <135892.rc697324197@nixpkgs.nixlore.dev>
In-Reply-To: <135892.patch.7159fac7402e@nixpkgs.nixlore.dev>
References: <135892@nixpkgs.nixlore.dev> <135892.patch.7159fac7402e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135892#discussion_r697324197
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/chia/default.nix b/pkgs/applications/blockchains/chia/default.nix
> @@ -64,6 +67,8 @@ python3Packages.buildPythonApplication rec {
>    disabledTests = [
>      "test_spend_through_n"
>      "test_spend_zero_coin"
> +    "test_default_cached_master_passphrase"
> +    "test_using_legacy_keyring"

Will investigate
[chia-1.2.4.log](https://github.com/NixOS/nixpkgs/files/7066183/chia-1.2.4.log)
