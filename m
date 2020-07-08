From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/networkd: update options
Date: Wed, 08 Jul 2020 18:41:46 +0000
Message-ID: <91960.rc451752056@nixpkgs.nixlore.dev>
In-Reply-To: <91960.patch.70407f09da97@nixpkgs.nixlore.dev>
References: <91960@nixpkgs.nixlore.dev> <91960.patch.70407f09da97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91960#discussion_r451752056
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -8,359 +8,730 @@ let
> [...]
> -    (assertOnlyFields [
> -      "AddressAutoconfiguration"  "OnLink"  "Prefix"
> -      "PreferredLifetimeSec" "ValidLifetimeSec"
> -    ])
> -    (assertValueOneOf "AddressAutoconfiguration" boolValues)
> -    (assertValueOneOf "OnLink" boolValues)
> -    (assertMinimum "PreferredLifetimeSec" 0)
> -    (assertMinimum "ValidLifetimeSec" 0)

Why were those two `assertMinimum`-tests removed?
