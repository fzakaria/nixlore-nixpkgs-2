From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/networkd: add/update Link/Netdev Options
Date: Sat, 15 Jan 2022 20:37:09 +0000
Message-ID: <154207.rc785349777@nixpkgs.nixlore.dev>
In-Reply-To: <154207.rc780907746@nixpkgs.nixlore.dev>
References: <154207@nixpkgs.nixlore.dev> <154207.rc780907746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154207#discussion_r785349777
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -253,22 +464,35 @@ let
> [...]
> +          "PeerPort"
>            "Protocol"
> +          "Peer"
> +          "Local"
>          ])
> -        (assertPort "Port")
>          (assertValueOneOf "Encapsulation" ["FooOverUDP" "GenericUDPEncapsulation"])
> +        (assertHasField "Port")

```suggestion
```
