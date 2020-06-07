From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helm: Use vendor instead of redownloading modules
Date: Sun, 07 Jun 2020 00:37:52 +0000
Message-ID: <89695.rc436312376@nixpkgs.nixlore.dev>
In-Reply-To: <89695.patch.678db89597c8@nixpkgs.nixlore.dev>
References: <89695@nixpkgs.nixlore.dev> <89695.patch.678db89597c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89695#discussion_r436312376
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/default.nix b/pkgs/applications/networking/cluster/helm/default.nix
> @@ -28,4 +28,4 @@ buildGoModule rec {
>      license = licenses.asl20;
>      maintainers = with maintainers; [ rlupton20 edude03 saschagrunert Frostman ];
>    };
> -}
> +}

It'd be nice if you configured your editor to leave these alone, as they're generally standard in most codebases, including nix.
