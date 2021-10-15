From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracker: patch failing test due to float comparison
Date: Fri, 15 Oct 2021 20:15:14 +0000
Message-ID: <141796.rc730091979@nixpkgs.nixlore.dev>
In-Reply-To: <141796.rc730088345@nixpkgs.nixlore.dev>
References: <141796@nixpkgs.nixlore.dev> <141796.rc730088345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141796#discussion_r730091979
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tracker/default.nix b/pkgs/development/libraries/tracker/default.nix
> @@ -44,6 +44,7 @@ stdenv.mkDerivation rec {
>        src = ./fix-paths.patch;
>        inherit asciidoc;
>      })
> +    ./test.patch # Upstream: https://gitlab.gnome.org/GNOME/tracker/-/issues/332

I have the issue on x86_64 and @davidak evince build seems to also have experienced it on x86_64 but not sure about it.
