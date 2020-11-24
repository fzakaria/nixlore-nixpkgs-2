From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] introduce patch(.diff) to slstatus and dmenu
Date: Tue, 24 Nov 2020 13:50:05 +0000
Message-ID: <102559.rc529558625@nixpkgs.nixlore.dev>
In-Reply-To: <102559.patch.03300fbd902e@nixpkgs.nixlore.dev>
References: <102559@nixpkgs.nixlore.dev> <102559.patch.03300fbd902e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102559#discussion_r529558625
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dmenu/default.nix b/pkgs/applications/misc/dmenu/default.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, fetchurl, libX11, libXinerama, libXft, zlib, patches ? [ ./xim.patch ] }:

This became obsolete after #98267 landed. Thus, the PR should be rebased.
