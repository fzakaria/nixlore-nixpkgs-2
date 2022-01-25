From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/miniflux: improve docs
Date: Tue, 25 Jan 2022 20:26:21 +0000
Message-ID: <153219.rc792091472@nixpkgs.nixlore.dev>
In-Reply-To: <153219.rc791960459@nixpkgs.nixlore.dev>
References: <153219@nixpkgs.nixlore.dev> <153219.rc791960459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153219#discussion_r792091472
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

I added a let binding to prevent the default and the docstring to diverge.
