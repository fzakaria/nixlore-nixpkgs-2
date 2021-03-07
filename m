From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Fix collection22
Date: Sun, 07 Mar 2021 14:57:35 +0000
Message-ID: <115306.rc589042159@nixpkgs.nixlore.dev>
In-Reply-To: <115306.rc589027191@nixpkgs.nixlore.dev>
References: <115306@nixpkgs.nixlore.dev> <115306.rc589027191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115306#discussion_r589042159
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/beets/default.nix b/pkgs/tools/audio/beets/default.nix
> @@ -1,24 +1,23 @@
>  { stdenv, lib, fetchFromGitHub, writeScript, glibcLocales, diffPlugins, substituteAll
>  , pythonPackages, imagemagick, gobject-introspection, gst_all_1
> -, runtimeShell
> -, unstableGitUpdater
> +, runtimeShell, unstableGitUpdater

I would format it with nixpkgs-fmt which would remove lots of the formatting.
