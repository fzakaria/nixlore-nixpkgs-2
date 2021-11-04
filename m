From: "GKasparov" <GKasparov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] picom-next: init at vNext
Date: Thu, 04 Nov 2021 23:43:13 +0000
Message-ID: <142171.rc743295208@nixpkgs.nixlore.dev>
In-Reply-To: <142171.rc743270291@nixpkgs.nixlore.dev>
References: <142171@nixpkgs.nixlore.dev> <142171.rc743270291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142171#discussion_r743295208
X-GitHub-Login: GKasparov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/picom/picom-next.nix b/pkgs/applications/window-managers/picom/picom-next.nix
> @@ -0,0 +1,13 @@
> [...]
> +    src = fetchFromGitHub {
> +      owner = "yshui";
> +      repo = "picom";
> +      rev = "fade045eadf171d2c732820d6ebde7d1943a1397";
> +      sha256 = "fPiLZ63+Bw5VCxVNqj9i5had2YLa+jFMMf85MYdqvHU=";
> +      };
> +    meta.maintainers = with maintainers; oldAttrs.meta.maintainers ++ [ GKasparov ];
> +  })

Added lib import, changed to lib.maintainers and fixed indents
