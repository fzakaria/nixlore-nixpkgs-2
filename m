From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v2ray-domain-list-community: 20230106031328 -> 20230202101858
Date: Sat, 04 Feb 2023 21:25:57 +0000
Message-ID: <214477.rc1096588130@nixpkgs.nixlore.dev>
In-Reply-To: <214477.patch.47ca9b763a27@nixpkgs.nixlore.dev>
References: <214477@nixpkgs.nixlore.dev> <214477.patch.47ca9b763a27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214477#discussion_r1096588130
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/v2ray-domain-list-community/default.nix b/pkgs/data/misc/v2ray-domain-list-community/default.nix
> @@ -3,14 +3,14 @@
>  let
>    generator = pkgsBuildBuild.buildGoModule rec {
>      pname = "v2ray-domain-list-community";
> -    version = "20230106031328";
> +    version = "20230202101858";

Latest version is `20230204071506`.
As this package has a high cadence of updates. I'll merge this.
Just make a new PR when you can.
