From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.autosubsync: init at unstable-2022-12-16
Date: Wed, 01 May 2024 11:15:44 +0000
Message-ID: <226938.rc1586192573@nixpkgs.nixlore.dev>
In-Reply-To: <226938.patch.00f09a201003@nixpkgs.nixlore.dev>
References: <226938@nixpkgs.nixlore.dev> <226938.patch.00f09a201003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226938#discussion_r1586192573
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/autosubsync-mpv.nix b/pkgs/applications/video/mpv/scripts/autosubsync-mpv.nix
> @@ -0,0 +1,36 @@
> +{ stdenvNoCC, fetchFromGitHub, alass, lib }:
> +
> +stdenvNoCC.mkDerivation rec {

Use `mpvScripts.buildLua` instead, that would simplify the derivation  :)
