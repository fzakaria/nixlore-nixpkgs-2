From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kanidm: add basic provisioning
Date: Fri, 17 May 2024 01:37:21 +0000
Message-ID: <251598.rc1604237400@nixpkgs.nixlore.dev>
In-Reply-To: <251598.patch.558fa6abc6d7@nixpkgs.nixlore.dev>
References: <251598@nixpkgs.nixlore.dev> <251598.patch.558fa6abc6d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251598#discussion_r1604237400
X-GitHub-Login: adamcstephens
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

I’d like to see unsupported in the name of this option. I know that’s a long word to add but we should be clear that this is something upstream fundamentally opposes.
