From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filebot: use FHS env
Date: Sat, 03 Sep 2022 20:08:59 +0000
Message-ID: <189546.rc962197332@nixpkgs.nixlore.dev>
In-Reply-To: <189546.rc962190791@nixpkgs.nixlore.dev>
References: <189546@nixpkgs.nixlore.dev> <189546.rc962190791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189546#discussion_r962197332
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/filebot/default.nix b/pkgs/applications/video/filebot/default.nix
> @@ -1,52 +1,60 @@
> [...]
> -  src = fetchurl {
> -    url = "https://web.archive.org/web/20220305095926/https://get.filebot.net/filebot/FileBot_${version}/FileBot_${version}-portable.tar.xz";
> -    sha256 = "sha256-3j0WmmamE9KUNwjOVZvrdFH5dS/9FHSdbLfcAsOzQOo=";
> -  };
> -
> -  unpackPhase = "tar xvf $src";
> +    src = fetchurl {
> +      url = "https://web.archive.org/web/20220305095926/https://get.filebot.net/filebot/FileBot_${version}/FileBot_${version}-portable.tar.xz";

This is from https://github.com/NixOS/nixpkgs/pull/122219. They seem to occasionally change the tarball without bumping the version number.
