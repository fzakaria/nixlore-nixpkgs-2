From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ardour: 6.5 -> 6.7
Date: Sat, 22 May 2021 01:41:54 +0000
Message-ID: <123930.rc637336747@nixpkgs.nixlore.dev>
In-Reply-To: <123930.patch.59c328fbdf1f@nixpkgs.nixlore.dev>
References: <123930@nixpkgs.nixlore.dev> <123930.patch.59c328fbdf1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123930#discussion_r637336747
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ardour/default.nix b/pkgs/applications/audio/ardour/default.nix
> @@ -144,12 +144,12 @@ stdenv.mkDerivation rec {
>    # Ardour's wscript requires git revision and date to be available.
>    # Since they are not, let's generate the file manually.
>    postPatch = ''
> -    printf '#include "libs/ardour/ardour/revision.h"\nnamespace ARDOUR { const char* revision = "${version}"; const char* date = ""; }\n' > libs/ardour/revision.cc
> +    printf '#include "libs/ardour/ardour/revision.h"\nnamespace ARDOUR { const char* revision = "6.7"; const char* date = ""; }\n' > libs/ardour/revision.cc

This doesn't look right.
