From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotify-cli-linux: init at 1.6.0
Date: Tue, 27 Oct 2020 16:30:32 +0000
Message-ID: <101547.rc512844653@nixpkgs.nixlore.dev>
In-Reply-To: <101547@nixpkgs.nixlore.dev>
References: <101547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101547#discussion_r512844653
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spotify-cli-linux/default.nix b/pkgs/development/python-modules/spotify-cli-linux/default.nix
> @@ -0,0 +1,22 @@
> +{ stdenv, buildPythonApplication, fetchPypi, isPy3k, lyricwikia, dbus-python }:
> +buildPythonApplication rec {
> +  pname = "spotify-cli-linux";

Why you need this file? It duplicates `pkgs/applications/audio/spotify-cli-linux/default.nix`.
