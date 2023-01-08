From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openconnect: add xdg-utils build dependency
Date: Sun, 08 Jan 2023 19:01:42 +0000
Message-ID: <205543.rc1064187975@nixpkgs.nixlore.dev>
In-Reply-To: <205543.rc1064130176@nixpkgs.nixlore.dev>
References: <205543@nixpkgs.nixlore.dev> <205543.rc1064130176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205543#discussion_r1064187975
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openconnect/common.nix b/pkgs/tools/networking/openconnect/common.nix
> @@ -15,6 +15,8 @@
>  , zlib
>  , vpnc-scripts
>  , PCSC
> +, useDefaultExternalBrowser ? lib.versionAtLeast version "9.00"

Yes, and users can also override buildInputs in the overlay.

> That said, not sure it's a huge deal having xdg-utils as an unused dependency in that scenario.

Exactly. I think it's a non issue.
