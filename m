From: "dylanmtaylor" <dylanmtaylor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform-providers.scalr: init at 1.0.4
Date: Tue, 21 Mar 2023 23:46:24 +0000
Message-ID: <222376.rc1144094308@nixpkgs.nixlore.dev>
In-Reply-To: <222376.rc1143990843@nixpkgs.nixlore.dev>
References: <222376@nixpkgs.nixlore.dev> <222376.rc1143990843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222376#discussion_r1144094308
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/providers.json b/pkgs/applications/networking/cluster/terraform-providers/providers.json
> @@ -972,6 +972,15 @@
>      "spdx": "MPL-2.0",
>      "vendorHash": "sha256-kh1wv7cuWCC1rP0WBQW95pFg53gZTakqGoMIDMDSmt0="
>    },
> +  "scalr": {
> +    "hash": "sha256-you7ohHHLbTAzwkEiErPSgf8Ppuw+EoZ+CDfOi35J4w=",
> +    "homepage": "https://registry.scalr.io/scalr/scalr",

I'm playing around with the overrideAttrs. I am trying to see if I can add it as a very special provider in the existing framework without having to make a new terraform-provider-scalr package folder.
