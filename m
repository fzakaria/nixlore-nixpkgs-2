From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filebot: use FHS env
Date: Sat, 03 Sep 2022 18:48:02 +0000
Message-ID: <189546.rc962190813@nixpkgs.nixlore.dev>
In-Reply-To: <189546.patch.867c189ae21f@nixpkgs.nixlore.dev>
References: <189546@nixpkgs.nixlore.dev> <189546.patch.867c189ae21f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189546#discussion_r962190813
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/filebot/default.nix b/pkgs/applications/video/filebot/default.nix
> @@ -1,52 +1,60 @@
> [...]
> -  meta = with lib; {
> -    description = "The ultimate TV and Movie Renamer";
> -    longDescription = ''
> -      FileBot is the ultimate tool for organizing and renaming your Movies, TV
> -      Shows and Anime as well as fetching subtitles and artwork. It's smart and
> -      just works.
> +    dontBuild = true;
> +    installPhase = ''

Missing pre and post hook.
