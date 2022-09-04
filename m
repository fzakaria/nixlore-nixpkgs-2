From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filebot: use FHS env
Date: Sun, 04 Sep 2022 00:07:42 +0000
Message-ID: <189546.rc962216096@nixpkgs.nixlore.dev>
In-Reply-To: <189546.rc962190813@nixpkgs.nixlore.dev>
References: <189546@nixpkgs.nixlore.dev> <189546.rc962190813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189546#discussion_r962216096
X-GitHub-Login: al3xtjames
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

What should these be set to?
