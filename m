From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/gitlab: Clean config dir, switch to puma, split PreStart script and more
Date: Fri, 19 Feb 2021 13:51:02 +0000
Message-ID: <113635.rc579199200@nixpkgs.nixlore.dev>
In-Reply-To: <113635.rc579101160@nixpkgs.nixlore.dev>
References: <113635@nixpkgs.nixlore.dev> <113635.rc579101160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113635#discussion_r579199200
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
> @@ -424,7 +424,7 @@ in {
>  
>          port = mkOption {
>            type = types.int;
> -          default = 465;
> +          default = 25;

Yeah, you're right that it could. I've added a release note. :)
