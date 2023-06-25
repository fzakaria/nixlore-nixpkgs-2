From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hostapd: rewrite to support multi-AP, WiFi 6, password from file, and more
Date: Sun, 25 Jun 2023 14:56:24 +0000
Message-ID: <222536.rc1241213089@nixpkgs.nixlore.dev>
In-Reply-To: <222536.rc1238064058@nixpkgs.nixlore.dev>
References: <222536@nixpkgs.nixlore.dev> <222536.rc1238064058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222536#discussion_r1241213089
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/hostapd.nix b/nixos/modules/services/networking/hostapd.nix
> @@ -1,222 +1,1283 @@
> [...]
> +# All hope abandon ye who enter here. hostapd's configuration
> +# format is ... special, and you won't be able to infer any
> +# of their assumptions from just reading the "documentation"
> +# (i.e. the example config). Assume footguns at all points -
> +# to make informed decisions you will probably need to look
> +# at hostapd's code. You have been warned, proceed with care.
> +let
> +  inherit

Let's leave those nitpicks out of the PR as it's already quite hairy, complicated and probably taking a lot of patience from the author. :)
