From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuner: init at 1.5.1
Date: Sun, 18 Dec 2022 21:58:17 +0000
Message-ID: <206687.rc1051673412@nixpkgs.nixlore.dev>
In-Reply-To: <206687.patch.55c8cbb4c2a4@nixpkgs.nixlore.dev>
References: <206687@nixpkgs.nixlore.dev> <206687.patch.55c8cbb4c2a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206687#discussion_r1051673412
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -38208,4 +38208,6 @@ with pkgs;
>    widevine-cdm = callPackage ../applications/networking/browsers/misc/widevine-cdm.nix { };
>  
>    alsa-scarlett-gui = callPackage ../applications/audio/alsa-scarlett-gui { };
> +
> +  tuner = callPackage ../applications/audio/tuner { };

Feels like the laziness is overflowing.
