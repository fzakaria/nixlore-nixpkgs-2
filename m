From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform-providers.dhall: init at 0.0.1
Date: Thu, 02 Dec 2021 08:54:02 +0000
Message-ID: <148067.rc760878938@nixpkgs.nixlore.dev>
In-Reply-To: <148067.patch.9bb7786e3310@nixpkgs.nixlore.dev>
References: <148067@nixpkgs.nixlore.dev> <148067.patch.9bb7786e3310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148067#discussion_r760878938
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/providers.json b/pkgs/applications/networking/cluster/terraform-providers/providers.json
> @@ -268,6 +268,14 @@
>      "vendorSha256": null,
>      "version": "2.16.0"
>    },
> +  "dhall": {
> +    "owner": "awakesecurity",
> +    "repo": "terraform-provider-dhall",

```suggestion
    "owner": "awakesecurity",
    "provider-source-address": "registry.terraform.io/awakesecurity/dhall",
    "repo": "terraform-provider-dhall",
```
