From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: added navidrome module
Date: Tue, 18 Aug 2020 15:32:58 +0000
Message-ID: <92621.rc472288228@nixpkgs.nixlore.dev>
In-Reply-To: <92621.rc459122683@nixpkgs.nixlore.dev>
References: <92621@nixpkgs.nixlore.dev> <92621.rc459122683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92621#discussion_r472288228
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/navidrome.nix b/nixos/modules/services/misc/navidrome.nix
> @@ -0,0 +1,116 @@
> [...]
> +
> +    users.users = optionalAttrs (cfg.user == "navidrome") ({
> +      navidrome = {
> +        description = "Navidrome service user";
> +        name = cfg.user;
> +        group = cfg.group;
> +        home = dataFolder;
> +        createHome = true;

Could you provide more details? Have I to use that line instead of which one(s)?
I can't find any reference on the manual.
