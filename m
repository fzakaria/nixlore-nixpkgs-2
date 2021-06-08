From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpvScripts.youtube-quality: init at unstable-2020-02-11
Date: Tue, 08 Jun 2021 00:44:10 +0000
Message-ID: <125284.rc647031141@nixpkgs.nixlore.dev>
In-Reply-To: <125284.patch.5fec9ad6315c@nixpkgs.nixlore.dev>
References: <125284@nixpkgs.nixlore.dev> <125284.patch.5fec9ad6315c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125284#discussion_r647031141
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/youtube-quality.nix b/pkgs/applications/video/mpv/scripts/youtube-quality.nix
> @@ -0,0 +1,39 @@
> +{ lib
> +, stdenvNoCC
> +, fetchFromGitHub
> +, oscSupport ? false
> +}:
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "mpv-playlistmanager";

Did you forget to change this?
