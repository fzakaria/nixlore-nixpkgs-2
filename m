From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] asusctl, supergfxctl: init, add nixos modules
Date: Sun, 20 Nov 2022 23:04:11 +0000
Message-ID: <201081.rc1027369916@nixpkgs.nixlore.dev>
In-Reply-To: <201081.rc1020974646@nixpkgs.nixlore.dev>
References: <201081@nixpkgs.nixlore.dev> <201081.rc1020974646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201081#discussion_r1027369916
X-GitHub-Login: SuperSandro2000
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

Try to find ``### APPLICATIONS`` or sort it near other applications but appending it provokes merge conflicts.
