From: "timstott" <timstott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] terraform-providers: Terraform 0.13 compatibility
Date: Wed, 30 Sep 2020 21:10:25 +0000
Message-ID: <99198.rc497802456@nixpkgs.nixlore.dev>
In-Reply-To: <99198.patch.72cd428dd20d@nixpkgs.nixlore.dev>
References: <99198@nixpkgs.nixlore.dev> <99198.patch.72cd428dd20d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99198#discussion_r497802456
X-GitHub-Login: timstott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/providers.json b/pkgs/applications/networking/cluster/terraform-providers/providers.json
> @@ -0,0 +1,1018 @@
> [...]
> +  "acme": {
> +    "owner": "getstackhead",
> +    "provider-source-address": "registry.terraform.io/getstackhead/acme",
> +    "repo": "terraform-provider-acme",
> +    "rev": "v1.5.0-patched",
> +    "sha256": "1wdrjpd3l0xadsa3lqhsc9c57g8x2qkwb76q824sk8za1a7lapii",
> +    "version": "1.5.0-patched"
> +  },

I have been using the `acme` provider to test. The remaining `"provider-source-address"` will be added within this PR.
