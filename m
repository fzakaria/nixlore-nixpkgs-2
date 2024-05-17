From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kanidm: add basic provisioning
Date: Fri, 17 May 2024 10:10:55 +0000
Message-ID: <251598.rc1604700511@nixpkgs.nixlore.dev>
In-Reply-To: <251598.rc1604237400@nixpkgs.nixlore.dev>
References: <251598@nixpkgs.nixlore.dev> <251598.rc1604237400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251598#discussion_r1604700511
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

Yes, this is definitely a good idea. Any ideas on how we can make sure that users know that any potential problems with provisioning should not be reported upstream?
