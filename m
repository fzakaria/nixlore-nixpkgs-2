From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers: Update alicloud to v1.144.0
Date: Wed, 24 Nov 2021 06:13:47 +0000
Message-ID: <147225.rc755728124@nixpkgs.nixlore.dev>
In-Reply-To: <147225.patch.40915ab80fd9@nixpkgs.nixlore.dev>
References: <147225@nixpkgs.nixlore.dev> <147225.patch.40915ab80fd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147225#discussion_r755728124
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/providers.json b/pkgs/applications/networking/cluster/terraform-providers/providers.json
> @@ -34,11 +34,13 @@
> [...]
> +    "provider-source-address": "registry.terraform.io/aliyun/alicloud",
>      "repo": "terraform-provider-alicloud",
> -    "rev": "v1.86.0",
> -    "sha256": "1hbv9ah7fd173sapwgsbg7790piwxw9zx90wfj5vz5b96ggbg28d",
> -    "version": "1.86.0"
> +    "rev": "v1.144.0",
> +    "sha256": "14nphpz15p83n6fsvvrnaz96nb87wvb10ri21hlhlsm2579zcbqd",
> +    "vendorSha256": null,

This one might need an actual value. You can insert a fake checksum and than trigger a build to get the actual one.
