From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/miniflux: improve docs
Date: Tue, 25 Jan 2022 20:17:22 +0000
Message-ID: <153219.rc792085367@nixpkgs.nixlore.dev>
In-Reply-To: <153219.rc791960459@nixpkgs.nixlore.dev>
References: <153219@nixpkgs.nixlore.dev> <153219.rc791960459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153219#discussion_r792085367
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/miniflux.nix b/nixos/modules/services/web-apps/miniflux.nix
> @@ -45,6 +45,9 @@ in
>            Configuration for Miniflux, refer to
>            <link xlink:href="https://miniflux.app/docs/configuration.html"/>
>            for documentation on the supported values.
> +
> +          Correct configuration for the database is already provided.
> +          By default, listens on localhost:8080.

> Just my thoughts, but I prefer to read nix sources as the best documentation.


This is precisely what I want to avoid. Documentation should be good enough not to have to read the source.
