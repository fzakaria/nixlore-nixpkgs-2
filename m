From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] terraform-providers: misc updates
Date: Sun, 02 Jan 2022 13:27:39 +0000
Message-ID: <153206.rc777210775@nixpkgs.nixlore.dev>
In-Reply-To: <153206.rc777210152@nixpkgs.nixlore.dev>
References: <153206@nixpkgs.nixlore.dev> <153206.rc777210152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153206#discussion_r777210775
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/providers.json b/pkgs/applications/networking/cluster/terraform-providers/providers.json
> @@ -188,10 +188,12 @@
>      "version": "2.1.2"
>    },
>    "cloudstack": {
> -    "owner": "terraform-providers",
> +    "owner": "cloudstack",
> +    "provider-source-address_broken": "registry.terraform.io/cloudstack/cloudstack",

Let's remove all the broken packages.
