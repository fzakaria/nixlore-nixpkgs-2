From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jamesdsp: add PulseAudio support
Date: Wed, 13 Apr 2022 20:06:49 +0000
Message-ID: <163170.rc849852436@nixpkgs.nixlore.dev>
In-Reply-To: <163170.patch.9cb508adf7d2@nixpkgs.nixlore.dev>
References: <163170@nixpkgs.nixlore.dev> <163170.patch.9cb508adf7d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163170#discussion_r849852436
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6808,7 +6808,8 @@ with pkgs;
>  
>    jadx = callPackage ../tools/security/jadx { };
>  
> -  jamesdsp = libsForQt5.callPackage ../applications/audio/jamesdsp { };
> +  jamesdsp = libsForQt5.callPackage ../applications/audio/jamesdsp { usePipewire = true; };

I think we should default pipe wire to true then. This makes overrides etc easier.
