From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helm: Use vendor instead of redownloading modules
Date: Thu, 11 Jun 2020 00:48:00 +0000
Message-ID: <89695.rc438483167@nixpkgs.nixlore.dev>
In-Reply-To: <89695.rc436312376@nixpkgs.nixlore.dev>
References: <89695@nixpkgs.nixlore.dev> <89695.rc436312376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89695#discussion_r438483167
X-GitHub-Login: c00w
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

Ironically enough - This was automated :D.
