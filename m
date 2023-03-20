From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gitea/forgejo: create static gzip and brotli files
Date: Mon, 20 Mar 2023 06:52:50 +0000
Message-ID: <218171.rc1141688959@nixpkgs.nixlore.dev>
In-Reply-To: <218171.rc1141510785@nixpkgs.nixlore.dev>
References: <218171@nixpkgs.nixlore.dev> <218171.rc1141510785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218171#discussion_r1141688959
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/forgejo/default.nix b/pkgs/applications/version-management/forgejo/default.nix
> @@ -1,9 +1,11 @@
>  { bash
>  , buildGoModule
>  , common-updater-scripts
> +, brotli

Fixed.
