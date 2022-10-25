From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ArchiSteamFarm: 5.2.8.3 -> 5.3.1.2
Date: Tue, 25 Oct 2022 13:54:40 +0000
Message-ID: <196057.rc1004522727@nixpkgs.nixlore.dev>
In-Reply-To: <196057.rc1002743431@nixpkgs.nixlore.dev>
References: <196057@nixpkgs.nixlore.dev> <196057.rc1002743431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196057#discussion_r1004522727
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ArchiSteamFarm/update.sh b/pkgs/applications/misc/ArchiSteamFarm/update.sh
> @@ -1,10 +1,8 @@
>  #!/usr/bin/env nix-shell
> -#!nix-shell -I nixpkgs=../../../.. -i bash -p curl gnused jq common-updater-scripts

The problem is that you then always need to cd into the directory where the update script is.
