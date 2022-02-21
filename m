From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitUpdater: init
Date: Mon, 21 Feb 2022 16:00:43 +0000
Message-ID: <161144.rc811263734@nixpkgs.nixlore.dev>
In-Reply-To: <161144.rc810806257@nixpkgs.nixlore.dev>
References: <161144@nixpkgs.nixlore.dev> <161144.rc810806257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161144#discussion_r811263734
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/mate/default.nix b/pkgs/desktops/mate/default.nix
> @@ -10,7 +10,7 @@ let
>        pkgs.genericUpdater {
>          inherit pname version odd-unstable;
>          attrPath = "mate.${pname}";
> -        versionLister = "${pkgs.common-updater-scripts}/bin/list-archive-two-level-versions ${url}";

Instead I am going to add the function `httpTwoLevelsUpdater`, which calls `genericUpdater` with this argument.
