From: "timstott" <timstott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers.datadog: 2.7.0 -> 3.2.0
Date: Wed, 02 Dec 2020 18:43:51 +0000
Message-ID: <104310.rc534398849@nixpkgs.nixlore.dev>
In-Reply-To: <104310.patch.3356b5e26239@nixpkgs.nixlore.dev>
References: <104310@nixpkgs.nixlore.dev> <104310.patch.3356b5e26239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104310#discussion_r534398849
X-GitHub-Login: timstott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/providers.json b/pkgs/applications/networking/cluster/terraform-providers/providers.json
> @@ -226,11 +226,12 @@
> [...]
> +    "owner": "DataDog",
> +    "provider-source-address": "registry.terraform.io/DataDog/datadog",
>      "repo": "terraform-provider-datadog",
> -    "rev": "v2.7.0",
> -    "sha256": "0cq11cjcm2nlszqhsrj425mk8dp0h5ljrrn7jplrbffp8g6wvadd",
> -    "version": "2.7.0"
> +    "rev": "v2.16.0",
> +    "sha256": "059bixrf2jx7wn6sb3xiszrh3yl5wx6i07wzmb0x7bk8vg45x4yp",

@rguevara84 could you rebase onto master and add
```suggestion
    "sha256": "059bixrf2jx7wn6sb3xiszrh3yl5wx6i07wzmb0x7bk8vg45x4yp",
    "vendorSha256": null,
```

This will allow it to build with Go module.
