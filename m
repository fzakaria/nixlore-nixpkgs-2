From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amarok: 2020-06-12 -> 2.9.71
Date: Mon, 15 Mar 2021 14:31:47 +0000
Message-ID: <116413.rc594386984@nixpkgs.nixlore.dev>
In-Reply-To: <116413.patch.3964931fa810@nixpkgs.nixlore.dev>
References: <116413@nixpkgs.nixlore.dev> <116413.patch.3964931fa810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116413#discussion_r594386984
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/amarok/default.nix b/pkgs/applications/audio/amarok/default.nix
> @@ -7,17 +7,12 @@
>  }:
>  
>  mkDerivation rec {
> -  pname = "amarok-unstable";

This is why unstable goes into version.
