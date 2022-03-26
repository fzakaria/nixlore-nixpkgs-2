From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python39Packages.cryptography: switch to pytestCheckHook, little cleanup, add SuperSandro2000 as maintainer
Date: Sat, 26 Mar 2022 13:55:05 +0000
Message-ID: <165381.rc835767738@nixpkgs.nixlore.dev>
In-Reply-To: <165381.patch.95d7a7bbf1df@nixpkgs.nixlore.dev>
References: <165381@nixpkgs.nixlore.dev> <165381.patch.95d7a7bbf1df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165381#discussion_r835767738
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cryptography/vectors.nix b/pkgs/development/python-modules/cryptography/vectors.nix
> @@ -18,6 +18,6 @@ buildPythonPackage rec {
>      homepage = "https://cryptography.io/en/latest/development/test-vectors/";
>      # Source: https://github.com/pyca/cryptography/tree/master/vectors;
>      license = with licenses; [ asl20 bsd3 ];
> -    maintainers = with maintainers; [ primeos ];
> +    maintainers = with maintainers; [ primeos SuperSandro2000 ];

```suggestion
    maintainers = with maintainers; [ SuperSandro2000 ];
```
