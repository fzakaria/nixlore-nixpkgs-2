From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spice-autorandr: init at 0.0.2
Date: Sun, 08 Oct 2023 19:00:57 +0000
Message-ID: <259784.rc1349761804@nixpkgs.nixlore.dev>
In-Reply-To: <259784.r1663532065@nixpkgs.nixlore.dev>
References: <259784@nixpkgs.nixlore.dev> <259784.r1663532065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259784#discussion_r1349761804
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -35509,6 +35509,8 @@ with pkgs;
>  
>    soundtracker = callPackage ../applications/audio/soundtracker { };
>  
> +  spice-autorandr = callPackage ../applications/misc/spice-autorandr { };

Can you use the new by-name structure https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#readme ?
