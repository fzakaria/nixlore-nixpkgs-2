From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sile: Add passthru, and change some pre/post hooks
Date: Fri, 03 Jun 2022 17:07:30 +0000
Message-ID: <175749.rc889170507@nixpkgs.nixlore.dev>
In-Reply-To: <175749.rc886910864@nixpkgs.nixlore.dev>
References: <175749@nixpkgs.nixlore.dev> <175749.rc886910864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175749#discussion_r889170507
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/sile/default.nix b/pkgs/tools/typesetting/sile/default.nix
> @@ -9,13 +9,15 @@
>  , icu
>  , fontconfig
>  , lua
> +# Use this to override the lua environment used by sile
> +, luaEnv ? null

If there are not strong objections to this PR, and considering @alerque is a bit stressed to see this change in the next `nix flake update`, I'd like to merge this.
