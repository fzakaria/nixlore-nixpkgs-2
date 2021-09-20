From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linode-cli: add updateScript
Date: Mon, 20 Sep 2021 12:44:30 +0000
Message-ID: <138547.rc712130790@nixpkgs.nixlore.dev>
In-Reply-To: <138547.rc711807018@nixpkgs.nixlore.dev>
References: <138547@nixpkgs.nixlore.dev> <138547.rc711807018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138547#discussion_r712130790
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/linode-cli/default.nix b/pkgs/tools/virtualization/linode-cli/default.nix
> @@ -13,9 +13,11 @@
>  let
>    # specVersion taken from: https://www.linode.com/docs/api/openapi.yaml at `info.version`.
>    specVersion = "4.104.0";
> +  specSha256 = "0lbky0djqsndp33067q6yir5525m3zcgkpvf1z16mkspkixzadqs";
> +  pkgSha256 = "08j7j9fpxh08vkczjqahb8r55bwks8p3ykrv6a2kfi309629nm96";

I plan using `update-source-version` for the usual packages. This package I have used unique labels because it has extra fields.
