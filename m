From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python310Packages.coincurve: 17.0.0 -> 18.0.0
Date: Tue, 24 Jan 2023 19:32:45 +0000
Message-ID: <206150.rc1085824332@nixpkgs.nixlore.dev>
In-Reply-To: <206150.patch.9fe9ae484a93@nixpkgs.nixlore.dev>
References: <206150@nixpkgs.nixlore.dev> <206150.patch.9fe9ae484a93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206150#discussion_r1085824332
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/electrum/ltc.nix b/pkgs/applications/misc/electrum/ltc.nix
> @@ -134,5 +134,7 @@ python3.pkgs.buildPythonApplication {
>      license = licenses.mit;
>      platforms = platforms.all;
>      maintainers = with maintainers; [ lourkeur ];
> +    # requires libsecp256k1 < 0.2.0
> +    broken = true;

```suggestion
```

builds and runs just as well as the other 2
