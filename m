From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corrscope: init at 0.7.0
Date: Mon, 15 Mar 2021 12:32:16 +0000
Message-ID: <114221.rc594294489@nixpkgs.nixlore.dev>
In-Reply-To: <114221.rc594259433@nixpkgs.nixlore.dev>
References: <114221@nixpkgs.nixlore.dev> <114221.rc594259433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114221#discussion_r594294489
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/corrscope/default.nix b/pkgs/applications/video/corrscope/default.nix
> @@ -0,0 +1,53 @@
> +{ mkDerivationWith
> +, python3Packages
> +, lib
> +, wrapQtAppsHook
> +, qtbase
> +, ffmpeg

Sorted by what, alphabetically? It's sorted by usage: expression-only -> nativeBuildInputs -> buildInputs. I wouldn't mind sorting them alphabetically within those groups but sorting all of them alphabetically seems silly to me.
