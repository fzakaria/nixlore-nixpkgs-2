From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upbound: init at 0.12.2
Date: Sat, 13 Aug 2022 15:24:19 +0000
Message-ID: <186452.rc945159801@nixpkgs.nixlore.dev>
In-Reply-To: <186452.patch.3a57080baad0@nixpkgs.nixlore.dev>
References: <186452@nixpkgs.nixlore.dev> <186452.patch.3a57080baad0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186452#discussion_r945159801
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/upbound/default.nix b/pkgs/development/tools/upbound/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description =
> +      "CLI for interacting with Upbound Cloud, Upbound Enterprise, and Universal Crossplane (UXP)";
> +    homepage = "https://upbound.io";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ lucperkins ];

```suggestion
    maintainers = with maintainers; [ lucperkins ];
    mainProgram = "up";
```
