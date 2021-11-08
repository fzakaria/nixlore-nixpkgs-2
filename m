From: "rski" <rski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mopidy-jellyfin: Init at 1.0.2
Date: Mon, 08 Nov 2021 15:45:02 +0000
Message-ID: <140131.rc744851119@nixpkgs.nixlore.dev>
In-Reply-To: <140131.patch.f11fdeffe304@nixpkgs.nixlore.dev>
References: <140131@nixpkgs.nixlore.dev> <140131.patch.f11fdeffe304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140131#discussion_r744851119
X-GitHub-Login: rski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mopidy/jellyfin.nix b/pkgs/applications/audio/mopidy/jellyfin.nix
> @@ -0,0 +1,24 @@
> +{ lib, python3Packages, mopidy }:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "mopidy-jellyfin";
> +  version = "1.0.0";

the latest release on pypi is 1.0.2
