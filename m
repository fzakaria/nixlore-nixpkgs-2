From: "miangraham" <miangraham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swayest-workstyle: init at 1.3.0
Date: Thu, 01 Sep 2022 01:31:22 +0000
Message-ID: <188994.rc960145376@nixpkgs.nixlore.dev>
In-Reply-To: <188994.rc959717088@nixpkgs.nixlore.dev>
References: <188994@nixpkgs.nixlore.dev> <188994.rc959717088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188994#discussion_r960145376
X-GitHub-Login: miangraham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -28274,6 +28274,8 @@ with pkgs;
>  
>    swaynag-battery = callPackage ../applications/misc/swaynag-battery {};
>  
> +  swayest-workstyle = callPackage ../applications/window-managers/sway/swayest-workstyle.nix { };

Agreed--applications/window-managers/i3 is similar. If it seems worthwhile, I can send another PR with a bunch of git mvs after this one is merged.
