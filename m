From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers.aiven: init at 2.1.14
Date: Tue, 08 Jun 2021 12:20:42 +0000
Message-ID: <126203.rc647384457@nixpkgs.nixlore.dev>
In-Reply-To: <126203.patch.4a56c948d2b0@nixpkgs.nixlore.dev>
References: <126203@nixpkgs.nixlore.dev> <126203.patch.4a56c948d2b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126203#discussion_r647384457
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/providers.json b/pkgs/applications/networking/cluster/terraform-providers/providers.json
> @@ -14,6 +14,15 @@
>      "sha256": "1wdrjpd3l0xadsa3lqhsc9c57g8x2qkwb76q824sk8za1a7lapii",
>      "version": "1.5.0-patched"
>    },
> +  "aiven": {
> +    "owner": "aiven",
> +    "provider-source-address": "registry.terraform.io/aiven/aiven",

When is this required, and when not? Do we have some docs about this?

Noticed I didn't set this for https://github.com/NixOS/nixpkgs/pull/125665…
