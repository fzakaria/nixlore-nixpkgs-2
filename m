From: "aacebedo" <aacebedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] asusctl, supergfxctl: init, add nixos modules
Date: Mon, 14 Nov 2022 20:59:36 +0000
Message-ID: <201081.rc1022060284@nixpkgs.nixlore.dev>
In-Reply-To: <201081.rc1020974646@nixpkgs.nixlore.dev>
References: <201081@nixpkgs.nixlore.dev> <201081.rc1020974646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201081#discussion_r1022060284
X-GitHub-Login: aacebedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -38062,4 +38062,6 @@ with pkgs;
>    aitrack = libsForQt5.callPackage ../applications/misc/aitrack { };
>  
>    widevine-cdm = callPackage ../applications/networking/browsers/misc/widevine-cdm.nix { };
> +
> +  asusctl = callPackage ../applications/system/asusctl { };

Where shall I put it exactly ? I don't see the logic in the all-packages.nix as everything is not sorted.
