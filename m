From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] age-plugin-ledger: init at 0.1.2
Date: Sun, 23 Jul 2023 14:10:01 +0000
Message-ID: <231275.rc1271454763@nixpkgs.nixlore.dev>
In-Reply-To: <231275.patch.326932c8e14e@nixpkgs.nixlore.dev>
References: <231275@nixpkgs.nixlore.dev> <231275.patch.326932c8e14e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231275#discussion_r1271454763
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/age-plugin-ledger/default.nix b/pkgs/tools/security/age-plugin-ledger/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  ] ++ lib.optional stdenv.isDarwin AppKit;
> +
> +  nativeCheckInputs = [
> +    rage
> +  ];
> +
> +  meta = with lib; {
> +    description = "Ledger Nano plugin for age";

```suggestion
    description = "A Ledger Nano plugin for age";
```
