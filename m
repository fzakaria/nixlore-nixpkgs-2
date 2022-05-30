From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/jellyfin: better defaults for hardware acceleration
Date: Mon, 30 May 2022 07:16:22 +0000
Message-ID: <175439.rc884494362@nixpkgs.nixlore.dev>
In-Reply-To: <175439.rc884493604@nixpkgs.nixlore.dev>
References: <175439@nixpkgs.nixlore.dev> <175439.rc884493604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175439#discussion_r884494362
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/jellyfin.nix b/nixos/modules/services/misc/jellyfin.nix
> @@ -64,14 +64,16 @@ in
>          AmbientCapabilities = "";
>          CapabilityBoundingSet = "";
>  
> -        # ProtectClock= adds DeviceAllow=char-rtc r

I guess its not relevant anymore because we are already dropped ProtectClock before that.
