From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunar-client: adapt and update to 3.0.7
Date: Tue, 25 Jul 2023 13:04:38 +0000
Message-ID: <243779.rc1273513621@nixpkgs.nixlore.dev>
In-Reply-To: <243779.rc1273507237@nixpkgs.nixlore.dev>
References: <243779@nixpkgs.nixlore.dev> <243779.rc1273507237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243779#discussion_r1273513621
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/lunar-client/default.nix b/pkgs/games/lunar-client/default.nix
> @@ -30,7 +30,10 @@ appimageTools.wrapType1 rec {
>    extraInstallCommands = ''
>      mkdir -p $out/share/applications
>      cp ${desktopItem}/share/applications/* $out/share/applications

How could this be done with appimageTools wrap?
