From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdm: 2.4.6 -> 2.5.2
Date: Mon, 17 Apr 2023 08:15:30 +0000
Message-ID: <225411.rc1168339344@nixpkgs.nixlore.dev>
In-Reply-To: <225411.rc1168335649@nixpkgs.nixlore.dev>
References: <225411@nixpkgs.nixlore.dev> <225411.rc1168335649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225411#discussion_r1168339344
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/pdm/default.nix b/pkgs/tools/package-management/pdm/default.nix
> @@ -7,22 +7,13 @@ let
> [...]
> -        version = "0.6.0";
> -        src = fetchFromGitHub {
> -          owner = "pradyunsg";
> -          repo = "installer";
> -          rev = version;
> -          hash = "sha256-IXznSrc/4LopgZDGFSC6cAOCbts+siKpdl5SvN1FFvA=";
> -        };
> -      });

And we already have 0.7.0. Sorry for the noise.
