From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] terraform-providers: various
Date: Sun, 27 Nov 2022 10:55:22 +0000
Message-ID: <203000.rc1032908873@nixpkgs.nixlore.dev>
In-Reply-To: <203000.patch.ef108aa7c3d3@nixpkgs.nixlore.dev>
References: <203000@nixpkgs.nixlore.dev> <203000.patch.ef108aa7c3d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203000#discussion_r1032908873
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/default.nix b/pkgs/applications/networking/cluster/terraform-providers/default.nix
> @@ -87,17 +87,24 @@ let
> [...]
>        removed = name: date: throw "the ${name} terraform provider removed from nixpkgs on ${date}";
>      in
>      lib.optionalAttrs config.allowAliases {
>        b2 = removed "b2" "2022/06";
> +      checkly = license "checkly" "2022/11";
>        checkpoint = removed "checkpoint" "2022/11";
> +      cloudscale = license "cloudscale" "2022/11";
> +      dhall = license "dhall" "2022/11";

cc @baloo
