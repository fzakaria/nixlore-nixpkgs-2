From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] picom-allusive: init for 0.3.1
Date: Sun, 01 Oct 2023 09:14:29 +0000
Message-ID: <257979.rc1342104800@nixpkgs.nixlore.dev>
In-Reply-To: <257979.patch.77c0a4caaf7b@nixpkgs.nixlore.dev>
References: <257979@nixpkgs.nixlore.dev> <257979.patch.77c0a4caaf7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257979#discussion_r1342104800
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -36826,6 +36826,8 @@ with pkgs;
>  
>    picom-jonaburg = callPackage ../applications/window-managers/picom/picom-jonaburg.nix { };
>  
> +  picom-allusive = callPackage ../applications/window-managers/picom/picom-allusive.nix { };

These should technically be in alphabetical order, so above jonaburg.
