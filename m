From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] terraform-providers: Terraform 0.13 compatibility
Date: Thu, 01 Oct 2020 13:10:40 +0000
Message-ID: <99198.rc498231480@nixpkgs.nixlore.dev>
In-Reply-To: <99198.patch.107707ad82ac@nixpkgs.nixlore.dev>
References: <99198@nixpkgs.nixlore.dev> <99198.patch.107707ad82ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99198#discussion_r498231480
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/update-provider b/pkgs/applications/networking/cluster/terraform-providers/update-provider
> @@ -0,0 +1,55 @@
> [...]
> +# shellcheck shell=bash
> +#
> +# Update a terraform provider to the latest version advertised at
> +# the provider source address.
> +set -euo pipefail
> +
> +# TODO: document usage
> +provider_name="$1"

Do you see an easy way to list and/or update all of the providers from the registry?
