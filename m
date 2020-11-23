From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] terraform-providers: build automated providers with Go module
Date: Mon, 23 Nov 2020 17:15:37 +0000
Message-ID: <103822.rc528867658@nixpkgs.nixlore.dev>
In-Reply-To: <103822.patch.61ebe1f9f603@nixpkgs.nixlore.dev>
References: <103822@nixpkgs.nixlore.dev> <103822.patch.61ebe1f9f603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103822#discussion_r528867658
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/providers.json b/pkgs/applications/networking/cluster/terraform-providers/providers.json
> @@ -66,12 +67,13 @@
> [...]
>      "provider-source-address": "registry.terraform.io/hashicorp/aws",
>      "repo": "terraform-provider-aws",
> -    "rev": "v2.65.0",
> -    "sha256": "005vs1qd6payicxldc9lr4w6kzr58xw9b930j52g1q7hlddl5mbb",
> -    "version": "2.65.0"
> +    "rev": "v3.15.0",
> +    "sha256": "0rxpdxg5p478sipbhq2x347gs5wrlwz4ggy9z007cbp34yhb2wka",
> +    "vendorSha256": "0vapfnd4c8jb15pdjnnb97vgsvfakjvl1czccbfy0znhdk2ynz02",

How would one update this? Shouldn't the update-provider script be updated to take care of that?
