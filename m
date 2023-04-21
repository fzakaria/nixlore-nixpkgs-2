From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qownnotes: build with Qt6
Date: Fri, 21 Apr 2023 02:44:45 +0000
Message-ID: <227301.rc1173250932@nixpkgs.nixlore.dev>
In-Reply-To: <227301.patch.57de621aaef7@nixpkgs.nixlore.dev>
References: <227301@nixpkgs.nixlore.dev> <227301.patch.57de621aaef7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227301#discussion_r1173250932
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/qownnotes/default.nix b/pkgs/applications/office/qownnotes/default.nix
> @@ -60,7 +61,7 @@ stdenv.mkDerivation {
>      changelog = "https://www.qownnotes.org/changelog.html";
>      downloadPage = "https://github.com/pbek/QOwnNotes/releases/tag/v${version}";
>      license = licenses.gpl2Only;
> -    maintainers = with maintainers; [ totoroot ];
> +    maintainers = with maintainers; [ pbek totoroot ];

It seems that pbek is not in the [maintainer-list](https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix).  @pbek  Would you like to add yourself to the maintainer list?
