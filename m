From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] treewide: get rid of `with lib;` and friends
Date: Fri, 13 Jan 2023 12:47:58 +0000
Message-ID: <209325.rc1069398740@nixpkgs.nixlore.dev>
In-Reply-To: <209325.r1247568821@nixpkgs.nixlore.dev>
References: <209325@nixpkgs.nixlore.dev> <209325.r1247568821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209325#discussion_r1069398740
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/fluidd.nix b/nixos/tests/fluidd.nix
> @@ -1,10 +1,8 @@
>  import ./make-test-python.nix ({ lib, ... }:
>  
> -with lib;
> -
>  {
>    name = "fluidd";
> -  meta.maintainers = with maintainers; [ vtuan10 ];
> +  meta.maintainers = with lib.maintainers; [ vtuan10 ];

Great change 👍🏼
