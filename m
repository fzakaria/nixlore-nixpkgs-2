From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ckb-next: remove myself from maintainers
Date: Sun, 03 Jul 2022 19:01:36 +0000
Message-ID: <179573.rc912524974@nixpkgs.nixlore.dev>
In-Reply-To: <179573.patch.51e9080f44d8@nixpkgs.nixlore.dev>
References: <179573@nixpkgs.nixlore.dev> <179573.patch.51e9080f44d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179573#discussion_r912524974
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/ckb-next.nix b/nixos/modules/hardware/ckb-next.nix
> @@ -48,6 +48,6 @@ in
>      };
>  
>      meta = {
> -      maintainers = with lib.maintainers; [ kierdavis ];
> +      maintainers = with lib.maintainers; [ ];

```suggestion
      maintainers = with lib.maintainers; [ superherointj ];
```
