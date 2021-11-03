From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] picom-next: init at vNext
Date: Wed, 03 Nov 2021 15:03:37 +0000
Message-ID: <142171.rc742034697@nixpkgs.nixlore.dev>
In-Reply-To: <142171.patch.4b5557d9ae09@nixpkgs.nixlore.dev>
References: <142171@nixpkgs.nixlore.dev> <142171.patch.4b5557d9ae09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142171#discussion_r742034697
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -28861,6 +28861,17 @@ with pkgs;
> [...]
> +    version="vNext";
> +      src = fetchFromGitHub {
> +      owner = "yshui";
> +      repo = "picom";
> +      rev = "fPiLZ63+Bw5VCxVNqj9i5had2YLa+jFMMf85MYdqvHU=";
> +      sha256 = "fPiLZ63+Bw5VCxVNqj9i5had2YLa+jFMMf85MYdqvHU=";
> +  };
> +    maintainers = with maintainers; [ GKasparov ];

```suggestion
    maintainers = with maintainers; oldAttrs.maintainers ++ [ GKasparov ];
```
