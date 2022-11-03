From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: add option mediaAutoRemove
Date: Thu, 03 Nov 2022 11:35:33 +0000
Message-ID: <199040.rc1012786692@nixpkgs.nixlore.dev>
In-Reply-To: <199040.rc1010933993@nixpkgs.nixlore.dev>
References: <199040@nixpkgs.nixlore.dev> <199040.rc1010933993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199040#discussion_r1012786692
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -575,6 +583,38 @@ in {
>        path = with pkgs; [ file imagemagick ffmpeg ];
>      };
>  
> +
> +  systemd.services.mastodon-media-prune =

Also I'd like to have more consistency in regards to the naming here. "Prune" is not mentioned in the upstream docs, right? How about `mastodon-media-auto-remove`?
