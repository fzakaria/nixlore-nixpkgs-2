From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gex: 0.4.0 -> 0.5.0
Date: Tue, 11 Jul 2023 03:59:57 +0000
Message-ID: <242765.rc1259145903@nixpkgs.nixlore.dev>
In-Reply-To: <242765.patch.08f19df3e79d@nixpkgs.nixlore.dev>
References: <242765@nixpkgs.nixlore.dev> <242765.patch.08f19df3e79d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242765#discussion_r1259145903
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gex/default.nix b/pkgs/applications/version-management/gex/default.nix
> @@ -8,24 +8,24 @@
> [...]
> +  cargoHash = "sha256-rkhkFnRDtMTWFM+E5C4jR7TWtHdy3WUtIzvGDDLHqtE=";
>  
>    meta = with lib; {
>      description = "Git Explorer: cross-platform git workflow improvement tool inspired by Magit";
>      homepage = "https://github.com/Piturnah/gex";
>      license = with licenses; [ asl20 /* or */ mit ];
> -    maintainers = with maintainers; [ azd325 Br1ght0ne ];
> +    maintainers = with maintainers; [ azd325 Br1ght0ne evanrichter ];

Would you please split this change into separate commits?
