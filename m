From: "tgharib" <tgharib@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] steam: many fixes
Date: Thu, 03 Feb 2022 15:26:32 +0000
Message-ID: <157907.rc798680467@nixpkgs.nixlore.dev>
In-Reply-To: <157907.patch.cc26ec0ba63f@nixpkgs.nixlore.dev>
References: <157907@nixpkgs.nixlore.dev> <157907.patch.cc26ec0ba63f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157907#discussion_r798680467
X-GitHub-Login: tgharib
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/steam/fhsenv.nix b/pkgs/games/steam/fhsenv.nix
> @@ -68,13 +56,6 @@ let
>  
>    runSh = writeScript "run.sh" ''

Since this variable is unused, this is redundant, no?
