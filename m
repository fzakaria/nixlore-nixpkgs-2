From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] terraform-providers: misc updates
Date: Sun, 02 Jan 2022 13:27:28 +0000
Message-ID: <153206.rc777210751@nixpkgs.nixlore.dev>
In-Reply-To: <153206.rc777210320@nixpkgs.nixlore.dev>
References: <153206@nixpkgs.nixlore.dev> <153206.rc777210320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153206#discussion_r777210751
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/providers.json b/pkgs/applications/networking/cluster/terraform-providers/providers.json
> @@ -824,9 +826,11 @@
>    },
>    "segment": {
>      "owner": "ajbosco",
> +    "provider-source-address_no_registry": null,

Let's remove it.
