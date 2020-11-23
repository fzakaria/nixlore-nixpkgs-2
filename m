From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] terraform-providers: handle go modules
Date: Mon, 23 Nov 2020 20:57:51 +0000
Message-ID: <104667.rc528991328@nixpkgs.nixlore.dev>
In-Reply-To: <104667.patch.071f99560451@nixpkgs.nixlore.dev>
References: <104667@nixpkgs.nixlore.dev> <104667.patch.071f99560451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104667#discussion_r528991328
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/update-provider b/pkgs/applications/networking/cluster/terraform-providers/update-provider
> @@ -1,42 +1,83 @@
> [...]
> +
> +If the provider is not in the list already, use the form '<owner>/<provider>'
> +to add the provider to the list:
> 
> -Example:
> -To update nixpkgs.terraform-providers.aws run:
> -./update-provider aws
> +    ./update-provider hetnercloud/hcloud

s/hetnercloud/hetznercloud/
