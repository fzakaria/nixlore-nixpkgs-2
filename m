From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/alps: init module
Date: Fri, 08 Jul 2022 14:26:03 +0000
Message-ID: <180598.rc916870895@nixpkgs.nixlore.dev>
In-Reply-To: <180598.rc916746091@nixpkgs.nixlore.dev>
References: <180598@nixpkgs.nixlore.dev> <180598.rc916746091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180598#discussion_r916870895
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/alps.nix b/nixos/modules/services/web-apps/alps.nix
> @@ -0,0 +1,99 @@
> [...]
> +
> +let
> +  cfg = config.services.alps;
> +in {
> +  options.services.alps = {
> +    enable = mkEnableOption "alps";
> +
> +    port = mkOption {

* The "neat shorthand" will AFAIU only appear in the end-result, so it's not that interesting, isn't it?
* I think it's a reasonable use-case to change the listenIP while wanting to keep the default port, hence two options.
