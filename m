From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] musescore: 4.0.2 -> 4.1.0
Date: Thu, 13 Jul 2023 16:25:08 +0000
Message-ID: <243298.rc1262793418@nixpkgs.nixlore.dev>
In-Reply-To: <243298.rc1262782820@nixpkgs.nixlore.dev>
References: <243298@nixpkgs.nixlore.dev> <243298.rc1262782820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243298#discussion_r1262793418
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/musescore/default.nix b/pkgs/applications/audio/musescore/default.nix
> @@ -8,27 +8,19 @@
> [...]
> -      hash = "sha256-tJ2M21i3geO9OsjUQKNatSXTkJ5U9qMT4RLNdJnyoKw=";
> -    })
> -  ];
>  
>    cmakeFlags = [
> -    "-DMUSESCORE_BUILD_CONFIG=release"
> -    # Disable the _usage_ of the `/bin/crashpad_handler` utility. See:
> -    # https://github.com/musescore/MuseScore/pull/15577

The cmake flags that are mentioned there were renamed, but I agree that some link to more details are useful, I linked the musescore issue instead.
