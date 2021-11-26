From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Fri, 26 Nov 2021 01:41:47 +0000
Message-ID: <141883.rc757182088@nixpkgs.nixlore.dev>
In-Reply-To: <141883.rc756806272@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev> <141883.rc756806272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#discussion_r757182088
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27253,6 +27253,7 @@ with pkgs;
>    pybitmessage = callPackage ../applications/networking/instant-messengers/pybitmessage { };
>  
>    qarma = libsForQt5.callPackage ../tools/misc/qarma { };
> +  qarmaForQt6 = libsForQt6.callPackage ../tools/misc/qarma-for-qt6 { };

Thats a huge task. Thanks for trying to do it! If you hit a roadbloack I would be totally fine for having Qt5 and Qt6 alongside each other for a while.
