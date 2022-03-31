From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers.namecheap: init at 2.1.0
Date: Thu, 31 Mar 2022 19:59:36 +0000
Message-ID: <166592.rc839971693@nixpkgs.nixlore.dev>
In-Reply-To: <166592.patch.3d90799ac8dd@nixpkgs.nixlore.dev>
References: <166592@nixpkgs.nixlore.dev> <166592.patch.3d90799ac8dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166592#discussion_r839971693
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/providers.json b/pkgs/applications/networking/cluster/terraform-providers/providers.json
> @@ -697,6 +697,16 @@
> [...]
> +  "namecheap": {
> +    "deleteVendor": true,
> +    "owner": "namecheap",
> +    "provider-source-address": "registry.terraform.io/namecheap/namecheap",
> +    "repo": "terraform-provider-namecheap",
> +    "rev": "v2.1.0",
> +    "sha256": "sha256-cms8YUL+SjTeYyIOQibksi8ZHEBYq2JlgTEpOO1uMZE=",
> +    "vendorSha256": "sha256-RHf4dxKtwR2FqrBVRlYJLBe7c+yZQD06zEYFA/pvHvk=",

```suggestion
    "vendorSha256": null,
```
