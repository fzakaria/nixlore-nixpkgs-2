From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] musescore: 4.0.2 -> 4.1.0
Date: Thu, 13 Jul 2023 16:15:03 +0000
Message-ID: <243298.rc1262782820@nixpkgs.nixlore.dev>
In-Reply-To: <243298.patch.8895d5561454@nixpkgs.nixlore.dev>
References: <243298@nixpkgs.nixlore.dev> <243298.patch.8895d5561454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243298#discussion_r1262782820
X-GitHub-Login: turion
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

Why remove the link to the PR?
