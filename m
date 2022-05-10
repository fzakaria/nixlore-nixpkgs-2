From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers.googleworkspace: init at 0.6.0
Date: Tue, 10 May 2022 02:58:24 +0000
Message-ID: <172262.rc868766862@nixpkgs.nixlore.dev>
In-Reply-To: <172262.patch.94bf0a58bfba@nixpkgs.nixlore.dev>
References: <172262@nixpkgs.nixlore.dev> <172262.patch.94bf0a58bfba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172262#discussion_r868766862
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/providers.json b/pkgs/applications/networking/cluster/terraform-providers/providers.json
> @@ -445,6 +445,16 @@
>      "vendorSha256": "sha256-l2OviwplP/Sg2ShaEA88pMwVTkREnLkFAzterjr2kvU=",
>      "version": "4.19.0"
>    },
> +  "googleworkspace": {
> +    "owner": "hashicorp",
> +    "provider-source-address": "registry.terraform.io/hashicorp/googleworkspace",
> +    "proxyVendor": true,

Doesn't seem to be needed?

```suggestion
```
