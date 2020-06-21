From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tornado: 5.1 -> 6.0.4
Date: Sun, 21 Jun 2020 01:48:13 +0000
Message-ID: <91201.rc443173375@nixpkgs.nixlore.dev>
In-Reply-To: <91201.patch.f3f1d0d92ccf@nixpkgs.nixlore.dev>
References: <91201@nixpkgs.nixlore.dev> <91201.patch.f3f1d0d92ccf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91201#discussion_r443173375
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tornado/default.nix b/pkgs/development/python-modules/tornado/default.nix
> @@ -6,18 +6,18 @@
> [...]
>  }:
>  
>  let
>    versionMap = {
>      "4.5.3" = {
>        sha256 = "02jzd23l4r6fswmwxaica9ldlyc2p6q8dk6dyff7j58fmdzf853d";
>      };
> -    "5.1" = {

we may want to keep around a v5 for applications which aren't ready to upgrade to 6
