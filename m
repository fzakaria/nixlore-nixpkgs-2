From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] logrotate service enhancements
Date: Fri, 11 Feb 2022 12:02:27 +0000
Message-ID: <159187.rc804587241@nixpkgs.nixlore.dev>
In-Reply-To: <159187.rc804563895@nixpkgs.nixlore.dev>
References: <159187@nixpkgs.nixlore.dev> <159187.rc804563895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159187#discussion_r804587241
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/logrotate.nix b/nixos/modules/services/logging/logrotate.nix
> @@ -112,7 +111,10 @@ in
>  
>    options = {
>      services.logrotate = {
> -      enable = mkEnableOption "the logrotate systemd service";
> +      enable = mkEnableOption "the logrotate systemd service" // {

Well, there's another argument if you want: we'll need to keep 'enable' as a compatibility setting anyway, so it doesn't hurt to keep? :P 

I don't particularly think my opinion is worth more than another's here, in case of disagreements like this if one side can't be convinced quickly I'll defer to a third opinion if any is given.
