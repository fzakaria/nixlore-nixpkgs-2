From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers.snowflake: init at 0.25.36
Date: Mon, 07 Mar 2022 20:53:52 +0000
Message-ID: <163198.rc821093898@nixpkgs.nixlore.dev>
In-Reply-To: <163198.patch.c9a4351bc977@nixpkgs.nixlore.dev>
References: <163198@nixpkgs.nixlore.dev> <163198.patch.c9a4351bc977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163198#discussion_r821093898
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/providers.json b/pkgs/applications/networking/cluster/terraform-providers/providers.json
> @@ -1005,6 +1005,15 @@
> [...]
> +  "snowflake": {
> +    "owner": "chanzuckerberg",
> +    "provider-source-address": "registry.terraform.io/chanzuckerberg/snowflake",
> +    "repo": "terraform-provider-snowflake",
> +    "rev": "v0.27.0",
> +    "sha256": "sha256-myzsEQuErItdjlm8nQgy4n7TlRYyqR26SDF7B4woudY=",
> +    "vendorSha256": "sha256-hSt9M16igpMM7/Hl5eJYz3tgat6JeJ5O45RDn1NsZ+I=",
> +    "version": "0.27.0"

Version on the registry is older than this, it will get downgraded automatically by our weekly update.

https://registry.terraform.io/providers/chanzuckerberg/snowflake/latest
