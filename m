From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mopidy-jellyfin: Init at 1.0.2
Date: Sat, 23 Oct 2021 09:20:58 +0000
Message-ID: <140131.rc734947599@nixpkgs.nixlore.dev>
In-Reply-To: <140131.rc725607429@nixpkgs.nixlore.dev>
References: <140131@nixpkgs.nixlore.dev> <140131.rc725607429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140131#discussion_r734947599
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mopidy/jellyfin.nix b/pkgs/applications/audio/mopidy/jellyfin.nix
> @@ -0,0 +1,25 @@
> +{ lib, python3Packages, mopidy }:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "Mopidy-Jellyfin";

[Resolved in code but not marked as resolved yet to discuss my question]
