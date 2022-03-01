From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Mycroft
Date: Tue, 01 Mar 2022 21:07:49 +0000
Message-ID: <161596.rc817141117@nixpkgs.nixlore.dev>
In-Reply-To: <161596.patch.ebd8d07e84c9@nixpkgs.nixlore.dev>
References: <161596@nixpkgs.nixlore.dev> <161596.patch.ebd8d07e84c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161596#discussion_r817141117
X-GitHub-Login: Mic92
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

Afaik all of these can be also derived from their default value so we only need minimal configuration here.
