From: "ndarwincorn" <ndarwincorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.cdktf-cli: init at 0.0.19
Date: Thu, 15 Oct 2020 18:44:48 +0000
Message-ID: <99602.rc505764107@nixpkgs.nixlore.dev>
In-Reply-To: <99602.rc505615220@nixpkgs.nixlore.dev>
References: <99602@nixpkgs.nixlore.dev> <99602.rc505615220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99602#discussion_r505764107
X-GitHub-Login: ndarwincorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
> @@ -17,6 +17,7 @@
>  , "bower2nix"
>  , "browserify"
>  , "castnow"
> +, {"cdktf-cli": "next"}

Just per [upstream docs](https://learn.hashicorp.com/tutorials/terraform/cdktf-install):

> Because cdktf is being constantly improved, we recommend keeping up to date with the cutting edge development version by using the @next tag.

But [all the markdown docs living in their repo](https://github.com/hashicorp/terraform-cdk/blob/master/docs/cli-commands.md) don't point to `next`, so I can change that to point to stable.
