From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Mycroft
Date: Tue, 01 Mar 2022 21:45:08 +0000
Message-ID: <161596.rc817165039@nixpkgs.nixlore.dev>
In-Reply-To: <161596.rc817141117@nixpkgs.nixlore.dev>
References: <161596@nixpkgs.nixlore.dev> <161596.rc817141117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161596#discussion_r817165039
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/mycroft.nix b/nixos/tests/mycroft.nix
> @@ -0,0 +1,377 @@
> [...]
> +
> +  machine = { pkgs, ... }:
> +  {
> +    services.mycroft = {
> +      enable = true;
> +    };
> +
> +    environment.etc."mycroft/mycroft.conf".text = ''

Yeah, I just pasted the whole config and toyed around with it, looking what it would take to get it to run. If we only need minimal configuration that's great, but we'd need to link a place where defaults can be looked up.
