From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/acme: Features and bug fixes
Date: Fri, 03 Dec 2021 18:41:08 +0000
Message-ID: <147784.rc762164440@nixpkgs.nixlore.dev>
In-Reply-To: <147784.rc758212350@nixpkgs.nixlore.dev>
References: <147784@nixpkgs.nixlore.dev> <147784.rc758212350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147784#discussion_r762164440
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -77,6 +77,7 @@ let
>  
>      unitConfig = {
>        ConditionPathExists = "!/var/lib/acme/.minica/key.pem";
> +      StartLimitIntervalSec = 0;

For those wondering - Mic92 did this in #147834 :)
