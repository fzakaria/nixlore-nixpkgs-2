From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kanidm: add basic provisioning
Date: Tue, 21 May 2024 11:35:23 +0000
Message-ID: <251598.rc1608168238@nixpkgs.nixlore.dev>
In-Reply-To: <251598.rc1604237400@nixpkgs.nixlore.dev>
References: <251598@nixpkgs.nixlore.dev> <251598.rc1604237400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251598#discussion_r1608168238
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kanidm/package.nix b/pkgs/by-name/ka/kanidm/package.nix
> @@ -13,6 +13,10 @@
>  , pam
>  , bashInteractive
>  , rust-jemalloc-sys
> +, kanidm
> +# If this is enabled, kanidm will be built with two patches allowing both
> +# oauth2 basic secrets and admin credentials to be provisioned
> +, enableSecretProvisioning ? false

Is there any place where these options are visible except in the source here?
If it’s only here, I think a comment is fine. A link to the (closed) upstream issue would also be nice.
