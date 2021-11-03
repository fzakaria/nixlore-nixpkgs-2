From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] picom-next: init at vNext
Date: Wed, 03 Nov 2021 15:29:59 +0000
Message-ID: <142171.rc742062578@nixpkgs.nixlore.dev>
In-Reply-To: <142171.rc742052837@nixpkgs.nixlore.dev>
References: <142171@nixpkgs.nixlore.dev> <142171.rc742052837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142171#discussion_r742062578
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -28861,6 +28861,17 @@ with pkgs;
> [...]
> +    version = "vNext";
> +      src = fetchFromGitHub {
> +      owner = "yshui";
> +      repo = "picom";
> +      rev = "fade045eadf171d2c732820d6ebde7d1943a1397";
> +      sha256 = "fPiLZ63+Bw5VCxVNqj9i5had2YLa+jFMMf85MYdqvHU=";
> +  };
> +    maintainers = with maintainers; oldAttrs.maintainers ++ [ GKasparov ];

It is still missing the `meta` on `oldAttrs.meta.maintainers`.
