From: "afreakk" <afreakk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plex: remove unused option `managePlugins`
Date: Mon, 07 Feb 2022 09:59:00 +0000
Message-ID: <158384.rc800488612@nixpkgs.nixlore.dev>
In-Reply-To: <158384.rc800251678@nixpkgs.nixlore.dev>
References: <158384@nixpkgs.nixlore.dev> <158384.rc800251678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158384#discussion_r800488612
X-GitHub-Login: afreakk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/plex.nix b/nixos/modules/services/misc/plex.nix
> @@ -6,6 +6,10 @@ let
>    cfg = config.services.plex;
>  in
>  {
> +  imports = [
> +    (mkRemovedOptionModule [ "services" "plex" "managePlugins" ] "Please ommit or define the option: `services.plex.extraPlugins' instead.")

thanks, changed in the new commit
