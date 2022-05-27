From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] syncthingtray: 1.1.3 -> 1.1.20
Date: Fri, 27 May 2022 12:37:49 +0000
Message-ID: <174875.rc883574991@nixpkgs.nixlore.dev>
In-Reply-To: <174875.rc883423881@nixpkgs.nixlore.dev>
References: <174875@nixpkgs.nixlore.dev> <174875.rc883423881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174875#discussion_r883574991
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qtforkawesome/default.nix b/pkgs/development/libraries/qtforkawesome/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  nativeBuildInputs = [
> +    cmake
> +    qttools
> +    perl
> +    perl.pkgs.YAML
> +  ];
> +  cmakeFlags = [
> +    "-DFORK_AWESOME_FONT_FILE=${fork_awesome_release}/fonts/forkawesome-webfont.woff2"

For reference, a follow-up PR is in https://github.com/NixOS/nixpkgs/pull/174929 .
