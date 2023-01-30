From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python310Packages.coincurve: 17.0.0 -> 18.0.0
Date: Mon, 30 Jan 2023 15:33:52 +0000
Message-ID: <206150.rc1090786414@nixpkgs.nixlore.dev>
In-Reply-To: <206150.patch.b0398b8882a2@nixpkgs.nixlore.dev>
References: <206150@nixpkgs.nixlore.dev> <206150.patch.b0398b8882a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206150#discussion_r1090786414
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-sr25519-bindings/default.nix b/pkgs/development/python-modules/py-sr25519-bindings/default.nix
> @@ -56,5 +56,7 @@ buildPythonPackage rec {
>      homepage = "https://github.com/polkascan/py-sr25519-bindings";
>      license = licenses.asl20;
>      maintainers = with maintainers; [ onny stargate01 ];
> +    # cargo.lock needs to be updated
> +    broken = true;

```suggestion
```

Addressed in https://github.com/NixOS/nixpkgs/pull/213595.

I don't think this PR should touch this package at all since it doesn't depend on coincurve or libsecp256k1 at all.
