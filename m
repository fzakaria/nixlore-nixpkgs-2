From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grab-site: 2.2.0 -> 2.2.2; pythonPackages.ludios_wpull: 3.0.7 -> 3.0.9
Date: Sat, 20 Nov 2021 05:22:43 +0000
Message-ID: <142826.rc753636351@nixpkgs.nixlore.dev>
In-Reply-To: <142826.rc753152425@nixpkgs.nixlore.dev>
References: <142826@nixpkgs.nixlore.dev> <142826.rc753152425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142826#discussion_r753636351
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/grab-site/default.nix b/pkgs/tools/backup/grab-site/default.nix
> @@ -3,25 +3,26 @@ let
>    python = python37.override {

It looks like I do not. grab-site seems to work fine with Python 3.8, so I have changed it to use `python38`. Python 3.9 does not work because of https://github.com/ArchiveTeam/ludios_wpull/issues/20.
