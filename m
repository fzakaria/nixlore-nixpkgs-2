From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xp-pen-deco-01-v2-driver: init at 3.2.3.220323-1
Date: Sat, 23 Jul 2022 10:44:19 +0000
Message-ID: <182218.rc928108740@nixpkgs.nixlore.dev>
In-Reply-To: <182218.patch.66327cf6873a@nixpkgs.nixlore.dev>
References: <182218@nixpkgs.nixlore.dev> <182218.patch.66327cf6873a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182218#discussion_r928108740
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/qt5-packages.nix b/pkgs/top-level/qt5-packages.nix
> @@ -235,5 +235,7 @@ in (kdeFrameworks // plasmaMobileGear // plasma5 // plasma5.thirdParty // kdeGea
>  
>    soundkonverter = callPackage ../applications/audio/soundkonverter {};
>  
> +  xp-pen-deco-01-v2-driver = callPackage ../os-specific/linux/pentablet-drivers/xp-pen-deco-01-v2-driver {};

In retrospect i feel a better name for the folder would be `xp-pen-drivers`, that way we can remove the `xp-pen` part from the individual packages folders. Also, `{}` -> `{ }`.
