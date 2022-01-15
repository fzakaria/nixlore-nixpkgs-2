From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/networkd: add/update Link/Netdev Options
Date: Sat, 15 Jan 2022 20:35:56 +0000
Message-ID: <154207.rc785349676@nixpkgs.nixlore.dev>
In-Reply-To: <154207.rc780911754@nixpkgs.nixlore.dev>
References: <154207@nixpkgs.nixlore.dev> <154207.rc780911754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154207#discussion_r785349676
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -131,34 +173,67 @@ let
> [...]
> +        (assertRange "Priority" 0 65535)
> +        (assertValueOneOf "MulticastQuerier" boolValues)
> +        (assertValueOneOf "MulticastSnooping" boolValues)
> +        (assertValueOneOf "VLANFiltering" boolValues)
> +        (assertValueOneOf "VLANProtocol" ["802.1q" "802.1ad"])
> +        (assertValueOneOf "STP" boolValues)
> +        (assertInt "MulticastIGMPVersion")
> +        (assertValueOneOf "MulticastIGMPVersion" [2 3])

```suggestion
        (assertValueOneOf "MulticastIGMPVersion" [2 3])
```
