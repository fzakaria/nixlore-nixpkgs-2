From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qownnotes: fix file dialog crashes
Date: Sun, 24 Oct 2021 16:24:22 +0000
Message-ID: <142195.rc735140886@nixpkgs.nixlore.dev>
In-Reply-To: <142195.rc731776476@nixpkgs.nixlore.dev>
References: <142195@nixpkgs.nixlore.dev> <142195.rc731776476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142195#discussion_r735140886
X-GitHub-Login: SuperSandro2000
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

Are you using GNOME?
