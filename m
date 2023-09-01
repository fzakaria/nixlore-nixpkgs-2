From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.json5: 0.9.9 -> 0.9.14
Date: Fri, 01 Sep 2023 01:59:56 +0000
Message-ID: <251639.rc1312453439@nixpkgs.nixlore.dev>
In-Reply-To: <251639.patch.a9b00e91aca4@nixpkgs.nixlore.dev>
References: <251639@nixpkgs.nixlore.dev> <251639.patch.a9b00e91aca4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251639#discussion_r1312453439
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/json5/default.nix b/pkgs/development/python-modules/json5/default.nix
> @@ -7,18 +7,18 @@
> [...]
> -    hash = "sha256-0ommoTv5q7YuLNF+ZPWW/Xg/8CwnPrF7rXJ+eS0joUs=";
> +    hash = "sha256-cshP1kraLENqWuQTlm4HPAP/0ywRRLFOJI8mteWcjR4=";
>    };
>  
>    nativeCheckInputs = [
> -    hypothesis
>      pytestCheckHook
> +    hypothesis

Is this change intended?
