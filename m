From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qownnotes: fix file dialog crashes
Date: Wed, 03 Nov 2021 10:34:05 +0000
Message-ID: <142195.rc741806507@nixpkgs.nixlore.dev>
In-Reply-To: <142195.rc731776476@nixpkgs.nixlore.dev>
References: <142195@nixpkgs.nixlore.dev> <142195.rc731776476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142195#discussion_r741806507
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/qownnotes/default.nix b/pkgs/applications/office/qownnotes/default.nix
> @@ -14,7 +15,7 @@ mkDerivation rec {
>      sha256 = "2c86d66ae427bdcd16d706b982cedaa669a27340f7819fc97a8e2b24c709e74f";
>    };
>  
> -  nativeBuildInputs = [ qmake qttools ];
> +  nativeBuildInputs = [ qmake qttools wrapGAppsHook ];

Sorry for the late response. No, I'm not running GNOME, but bspwm without a DE.
Do you think the crashes I'm experiencing are just because I'm just missing some library on my system?
Other applications (Qt and GTK) can launch file dialogs just fine...
