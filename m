From: "stevenroose" <stevenroose@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/peertube: init service
Date: Tue, 13 Apr 2021 13:17:18 +0000
Message-ID: <119110.rc612437210@nixpkgs.nixlore.dev>
In-Reply-To: <119110.rc612436225@nixpkgs.nixlore.dev>
References: <119110@nixpkgs.nixlore.dev> <119110.rc612436225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119110#discussion_r612437210
X-GitHub-Login: stevenroose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/peertube.nix b/nixos/modules/services/web-apps/peertube.nix
> @@ -0,0 +1,387 @@
> [...]
> +      logs: '/var/lib/peertube/storage/logs/'
> +      previews: '/var/lib/peertube/storage/previews/'
> +      thumbnails: '/var/lib/peertube/storage/thumbnails/'
> +      torrents: '/var/lib/peertube/storage/torrents/'
> +      captions: '/var/lib/peertube/storage/captions/'
> +      cache: '/var/lib/peertube/storage/cache/'
> +      plugins: '/var/lib/peertube/storage/plugins/'
> +      client_overrides: '/var/lib/peertube/storage/client-overrides/'

Can they be overwritten in an extra config file?
