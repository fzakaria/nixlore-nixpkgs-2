From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/gitlab: Clean config dir, switch to puma, split PreStart script and more
Date: Fri, 19 Feb 2021 10:59:30 +0000
Message-ID: <113635.rc579101160@nixpkgs.nixlore.dev>
In-Reply-To: <113635.patch.ca725e7fcdde@nixpkgs.nixlore.dev>
References: <113635@nixpkgs.nixlore.dev> <113635.patch.ca725e7fcdde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113635#discussion_r579101160
X-GitHub-Login: aanderse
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

It's this going to break anyone's setup? If so are release notes appropriate?
