From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nzbhydra2: init at 3.8.0
Date: Wed, 07 Oct 2020 14:23:07 +0000
Message-ID: <99559.rc501054403@nixpkgs.nixlore.dev>
In-Reply-To: <99559.rc499256017@nixpkgs.nixlore.dev>
References: <99559@nixpkgs.nixlore.dev> <99559.rc499256017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99559#discussion_r501054403
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -347,6 +347,7 @@ in
>        #mailman = 316;  # removed 2019-08-30
>        zigbee2mqtt = 317;
>        # shadow = 318; # unused
> +      nzbhydra2 = 319;

Thanks! I didn't know.

From the RFC

> All unnecessary static ids can over time be removed from the central listing, replacing them with DynamicUser where applicable and/or dynamic ids allocated by NixOS.

A bit of an aside, but is this work ongoing? And are PRs accepted for this?
