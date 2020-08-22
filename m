From: "tcbravo" <tcbravo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ashuffle: init at version 3.4.0
Date: Sat, 22 Aug 2020 11:58:54 +0000
Message-ID: <89186.rc475083237@nixpkgs.nixlore.dev>
In-Reply-To: <89186.rc475082054@nixpkgs.nixlore.dev>
References: <89186@nixpkgs.nixlore.dev> <89186.rc475082054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89186#discussion_r475083237
X-GitHub-Login: tcbravo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ashuffle/default.nix b/pkgs/applications/audio/ashuffle/default.nix
> @@ -0,0 +1,30 @@
> +{ stdenv, fetchFromGitHub, cmake, git, pkg-config, mpd_clientlib, meson, ninja }:

Good catch.
