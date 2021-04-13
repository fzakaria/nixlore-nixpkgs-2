From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/peertube: init service
Date: Tue, 13 Apr 2021 14:01:10 +0000
Message-ID: <119110.rc612475543@nixpkgs.nixlore.dev>
In-Reply-To: <119110.rc612436225@nixpkgs.nixlore.dev>
References: <119110@nixpkgs.nixlore.dev> <119110.rc612436225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119110#discussion_r612475543
X-GitHub-Login: Izorkin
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

Example:
```
dataDir = "/opt/data";
extraConfig = ''
  storage:
    tmp: '/opt/data/peertube/storage/tmp/'
    logs: '/opt/data/peertube/storage/logs/'
    cache: '/opt/data/peertube/storage/cache/'
'';
```
