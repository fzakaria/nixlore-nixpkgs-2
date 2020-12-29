From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fishPlugins: create scope and add some plugins
Date: Tue, 29 Dec 2020 09:54:53 +0000
Message-ID: <107834.rc549641812@nixpkgs.nixlore.dev>
In-Reply-To: <107834.patch.d94921db12d9@nixpkgs.nixlore.dev>
References: <107834@nixpkgs.nixlore.dev> <107834.patch.d94921db12d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107834#discussion_r549641812
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -156,6 +156,7 @@ mapAliases ({
>    firefoxWrapper = firefox;           # 2015-09
>  
>    firestr = throw "firestr has been removed."; # added 2019-12-08
> +  fish-foreign-env = fishPlugins.fish-foreign-env;

Also add a date, please.
