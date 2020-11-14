From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.phonemizer: init at 2.2.1
Date: Sat, 14 Nov 2020 16:20:57 +0000
Message-ID: <103714.rc523435946@nixpkgs.nixlore.dev>
In-Reply-To: <103714.rc523419298@nixpkgs.nixlore.dev>
References: <103714@nixpkgs.nixlore.dev> <103714.rc523419298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103714#discussion_r523435946
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/phonemizer/default.nix b/pkgs/development/python-modules/phonemizer/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +    sed -i -e '/\'pytest-runner\'/d setup.py
> +  '';
> +
> +  patches = [
> +    (substituteAll {
> +      src = ./backend-paths.patch;
> +      espeak = "${lib.getBin espeak-ng}/bin/espeak";
> +      festival = "${lib.getBin festival}/bin/festival";

Fine by me.
