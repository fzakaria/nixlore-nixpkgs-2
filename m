From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] picom-next: init at vNext
Date: Wed, 03 Nov 2021 15:36:24 +0000
Message-ID: <142171.rc742068956@nixpkgs.nixlore.dev>
In-Reply-To: <142171.patch.4b5557d9ae09@nixpkgs.nixlore.dev>
References: <142171@nixpkgs.nixlore.dev> <142171.patch.4b5557d9ae09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142171#discussion_r742068956
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -28869,7 +28869,7 @@ with pkgs;
>        rev = "fade045eadf171d2c732820d6ebde7d1943a1397";
>        sha256 = "fPiLZ63+Bw5VCxVNqj9i5had2YLa+jFMMf85MYdqvHU=";
>    };
> -    maintainers = with maintainers; oldAttrs.maintainers ++ [ GKasparov ];
> +    meta.maintainers = with maintainers; oldAttrs.maintainers ++ [ GKasparov ];

```suggestion
    meta.maintainers = with maintainers; oldAttrs.meta.maintainers ++ [ GKasparov ];
```
