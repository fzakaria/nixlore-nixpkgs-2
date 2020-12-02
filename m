From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechatScripts.colorize_nicks: init at 27
Date: Wed, 02 Dec 2020 00:53:48 +0000
Message-ID: <105633.rc533822071@nixpkgs.nixlore.dev>
In-Reply-To: <105633.rc533819199@nixpkgs.nixlore.dev>
References: <105633@nixpkgs.nixlore.dev> <105633.rc533819199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105633#discussion_r533822071
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/weechat/scripts/colorize_nicks/default.nix b/pkgs/applications/networking/irc/weechat/scripts/colorize_nicks/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchurl {
> +    url = "https://github.com/weechat/scripts/raw/bc8a9051800779a036ba11689a277cd5f03657b2/python/colorize_nicks.py";
> +    sha256 = "0hiay88vvy171jiq6ahflm0ipb7sslfxwhmmm8psv6qk19rv2sxs";
> +  };
> +
> +  unpackPhase = ''
> +    :
> +  '';

Do you have a reference for `doUnpack`? I don't seem to be able to find it anywhere.
