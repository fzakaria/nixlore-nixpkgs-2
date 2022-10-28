From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evolution-ews: fix missing schemas
Date: Fri, 28 Oct 2022 20:21:11 +0000
Message-ID: <190960.rc1008436029@nixpkgs.nixlore.dev>
In-Reply-To: <190960.patch.e09449491576@nixpkgs.nixlore.dev>
References: <190960@nixpkgs.nixlore.dev> <190960.patch.e09449491576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190960#discussion_r1008436029
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/core/evolution-data-server/default.nix b/pkgs/desktops/gnome/core/evolution-data-server/default.nix
> @@ -153,40 +150,28 @@ stdenv.mkDerivation rec {
> [...]
> -          ];
> -        }
> -        ''
> -          unpackPhase
> -          cd "''${sourceRoot:-.}"
> -          git init
> -          git add -A
> -          spatch --sp-file "${./hardcode-gsettings.cocci}" --dir . --in-place

Please remove the old file.
