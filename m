From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rmlint: darwin.support
Date: Mon, 05 Apr 2021 04:40:17 +0000
Message-ID: <118461.rc606915060@nixpkgs.nixlore.dev>
In-Reply-To: <118461.rc606835591@nixpkgs.nixlore.dev>
References: <118461@nixpkgs.nixlore.dev> <118461.rc606835591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118461#discussion_r606915060
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/rmlint/default.nix b/pkgs/tools/misc/rmlint/default.nix
> @@ -18,6 +18,8 @@
>  , wrapGAppsHook
>  , withGui ? false }:
>  
> +assert withGui -> !stdenv.isDarwin;
> +

Maybe that wouldn't be such a good idea.
