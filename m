From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitUpdater: init
Date: Mon, 21 Feb 2022 06:17:32 +0000
Message-ID: <161144.rc810806257@nixpkgs.nixlore.dev>
In-Reply-To: <161144.patch.005ac63a1910@nixpkgs.nixlore.dev>
References: <161144@nixpkgs.nixlore.dev> <161144.patch.005ac63a1910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161144#discussion_r810806257
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/mate/default.nix b/pkgs/desktops/mate/default.nix
> @@ -10,7 +10,7 @@ let
>        pkgs.genericUpdater {
>          inherit pname version odd-unstable;
>          attrPath = "mate.${pname}";
> -        versionLister = "${pkgs.common-updater-scripts}/bin/list-archive-two-level-versions ${url}";

I wonder if we should have a function that creates this text `pkgs.common-updater-scripts.versionListers.archiveTwoLevelVersions { inherit url; }`.
