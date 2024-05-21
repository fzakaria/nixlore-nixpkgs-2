From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kanidm: add basic provisioning
Date: Tue, 21 May 2024 13:19:57 +0000
Message-ID: <251598.rc1608323902@nixpkgs.nixlore.dev>
In-Reply-To: <251598.rc1604237400@nixpkgs.nixlore.dev>
References: <251598@nixpkgs.nixlore.dev> <251598.rc1604237400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251598#discussion_r1608323902
X-GitHub-Login: oddlama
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

I've added a comment for now, including upstream link and a notice for where to report issues with provisioning.
