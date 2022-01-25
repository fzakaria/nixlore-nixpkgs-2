From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/miniflux: improve docs
Date: Tue, 25 Jan 2022 17:32:11 +0000
Message-ID: <153219.rc791960459@nixpkgs.nixlore.dev>
In-Reply-To: <153219.patch.9a303957b927@nixpkgs.nixlore.dev>
References: <153219@nixpkgs.nixlore.dev> <153219.patch.9a303957b927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153219#discussion_r791960459
X-GitHub-Login: sikmir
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

Perhaps some day default port changed, description becomes outdated in such case. Extra effort required to keep it up to date. Just my thoughts, but I prefer to read nix sources as the best documentation.
