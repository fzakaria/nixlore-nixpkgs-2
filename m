From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fscryptctl-experimental: remove the package
Date: Sun, 07 Nov 2021 18:36:18 +0000
Message-ID: <144885.rc744298424@nixpkgs.nixlore.dev>
In-Reply-To: <144885.rc744271698@nixpkgs.nixlore.dev>
References: <144885@nixpkgs.nixlore.dev> <144885.rc744271698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144885#discussion_r744298424
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -267,6 +267,7 @@ mapAliases ({
>      and has only been used for old fontconfig caches.
>    '';
>    foomatic_filters = foomatic-filters;  # 2016-08
> +  fscryptctl-experimental = throw "The package fscryptctl-experimental has been removed. Please switch to fscryptctl."; # 2021-11-07

Shouldn't really matter but thanks for the review.
