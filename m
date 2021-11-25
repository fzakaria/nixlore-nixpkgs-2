From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Thu, 25 Nov 2021 19:20:03 +0000
Message-ID: <141883.rc757096624@nixpkgs.nixlore.dev>
In-Reply-To: <141883.rc756806272@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev> <141883.rc756806272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#discussion_r757096624
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27253,6 +27253,7 @@ with pkgs;
>    pybitmessage = callPackage ../applications/networking/instant-messengers/pybitmessage { };
>  
>    qarma = libsForQt5.callPackage ../tools/misc/qarma { };
> +  qarmaForQt6 = libsForQt6.callPackage ../tools/misc/qarma-for-qt6 { };

this is temporary, to compare qt5 and qt6 builds. goal is to move to qt6 by default
