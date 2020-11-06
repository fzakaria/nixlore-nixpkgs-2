From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [20.09] kdeApplications: Use latest qt515 by default
Date: Fri, 06 Nov 2020 01:16:14 +0000
Message-ID: <102347.rc518466500@nixpkgs.nixlore.dev>
In-Reply-To: <102347.rc517981563@nixpkgs.nixlore.dev>
References: <102347@nixpkgs.nixlore.dev> <102347.rc517981563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102347#discussion_r518466500
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/default.nix b/pkgs/desktops/plasma-5/default.nix
> @@ -83,7 +82,6 @@ let
>              setupHook = args.setupHook or defaultSetupHook;
>  
>              meta = {
> -              broken = lib.versionAtLeast qtbase.version "5.15";

because it's based on qt 5.12 and 5.13 https://community.kde.org/Schedules/Plasma_5
