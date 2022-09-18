From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grb unstable init, vul 2020-02-15 -> 2022-07-02
Date: Sun, 18 Sep 2022 02:01:48 +0000
Message-ID: <189873.rc973648691@nixpkgs.nixlore.dev>
In-Reply-To: <189873.patch.9fc93d921b32@nixpkgs.nixlore.dev>
References: <189873@nixpkgs.nixlore.dev> <189873.patch.9fc93d921b32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189873#discussion_r973648691
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -15186,13 +15186,18 @@
> [...]
> +    {
>        fingerprint = "7B9E E848 D074 AE03 7A0C  651A 8ED4 DEF7 375A 30C8";
> -    }];
> +    }
> +    {
> +      fingerprint = "208A 2A66 8A2F CDE7 B5D3 8F64 CDDC 792F 6552 51ED";
> +    }
> +    ];

```suggestion
    }];
```
