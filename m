From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] nixos/networkd: add some missing options
Date: Tue, 07 Mar 2023 06:30:39 +0000
Message-ID: <218721.rc1127393254@nixpkgs.nixlore.dev>
In-Reply-To: <218721.patch.0ddfb0a5dfc4@nixpkgs.nixlore.dev>
References: <218721@nixpkgs.nixlore.dev> <218721.patch.0ddfb0a5dfc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218721#discussion_r1127393254
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -918,6 +953,465 @@ let
> [...]
> +        (assertRange "VNI" 1 16777215)
> +        (assertValueOneOf "AssociatedWith" [ "use" "self" "master" "router" ])
> +      ];
> +
> +      sectionBridgeMDB = checkUnitConfig "BridgeMDB" [
> +        (assertOnlyFields [
> +          "MulticastGroupAddress"
> +          "VLANid"

```suggestion
          "VLANId"
```
