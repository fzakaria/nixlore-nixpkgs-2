From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] nixos/networkd: add some missing options
Date: Tue, 07 Mar 2023 21:50:30 +0000
Message-ID: <218721.rc1128635738@nixpkgs.nixlore.dev>
In-Reply-To: <218721.rc1127388544@nixpkgs.nixlore.dev>
References: <218721@nixpkgs.nixlore.dev> <218721.rc1127388544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218721#discussion_r1128635738
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -918,6 +953,465 @@ let
>          (assertMacAddress "MACAddress")
>        ];
>  
> +      sectionBridge = checkUnitConfig "Bridge" [
> +        (assertOnlyFields [

Thanks for taking the time to review this!

No, I just missed them.
