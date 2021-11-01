From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinc: Add `notify` option to make the systemd service of type "notify"
Date: Mon, 01 Nov 2021 21:32:30 +0000
Message-ID: <144118.rc740544601@nixpkgs.nixlore.dev>
In-Reply-To: <144118.rc740471764@nixpkgs.nixlore.dev>
References: <144118@nixpkgs.nixlore.dev> <144118.rc740471764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144118#discussion_r740544601
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tinc.nix b/nixos/modules/services/networking/tinc.nix
> @@ -279,6 +279,16 @@ in
> [...]
>  
> +            notify = mkOption {
> +              default = false;
> +              type = types.bool;
> +              description = ''
> +                Whether to set the system service type to "notify"; enable this if you want
> +                to use system-notify in your tinc-up hook to tell systemd when the VPN interface
> +                is up.

> Some example here would be nice like you did in the PR message:

Could you point me at how to do fully-fledged nix configuration examples in an option description with DocBook? I'd like to include the full `environment.etc`... example from https://github.com/NixOS/nixpkgs/pull/144118#issuecomment-956406822, since that's really what people will need to use this with, but I'm not sure how to make that appear right in the manual and the options search.
