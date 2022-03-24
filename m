From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] initrd: Opt-in bare bones systemd-based initrd
Date: Thu, 24 Mar 2022 17:59:12 +0000
Message-ID: <164943.rc834584707@nixpkgs.nixlore.dev>
In-Reply-To: <164943.rc834196298@nixpkgs.nixlore.dev>
References: <164943@nixpkgs.nixlore.dev> <164943.rc834196298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164943#discussion_r834584707
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/systemd-lib.nix b/nixos/lib/systemd-lib.nix
> @@ -382,6 +391,22 @@ in rec {
>          '';
>      };
>  
> +  initrdServiceToUnit = name: def:

I pushed e3083decc4dea10e34ac08b705ea74808cefa524, which removes initrdServiceToUnit and replaces it just with serviceToUnit, which still seems to work. PTAL.
