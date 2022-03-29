From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers.utils: init at 0.17.17
Date: Tue, 29 Mar 2022 08:47:35 +0000
Message-ID: <166206.rc837220101@nixpkgs.nixlore.dev>
In-Reply-To: <166206.patch.29851c02d013@nixpkgs.nixlore.dev>
References: <166206@nixpkgs.nixlore.dev> <166206.patch.29851c02d013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166206#discussion_r837220101
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/providers.json b/pkgs/applications/networking/cluster/terraform-providers/providers.json
> @@ -1141,6 +1141,15 @@
>      "vendorSha256": null,
>      "version": "1.31.0"
>    },
> +  "utils": {
> +    "owner": "cloudposse",
> +    "provider-source-address": "registry.terraform.io/cloudposse/terraform-provider-utils",

`cloudposse/terraform-provider-utils` doesn't exist on the registry.
```suggestion
    "provider-source-address": "registry.terraform.io/cloudposse/utils",
```
