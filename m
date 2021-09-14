From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad: Allow opening .dwg files
Date: Tue, 14 Sep 2021 16:55:20 +0000
Message-ID: <137638.rc708462684@nixpkgs.nixlore.dev>
In-Reply-To: <137638.patch.5f191ca827af@nixpkgs.nixlore.dev>
References: <137638@nixpkgs.nixlore.dev> <137638.patch.5f191ca827af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137638#discussion_r708462684
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/freecad/default.nix b/pkgs/applications/graphics/freecad/default.nix
> @@ -56,6 +57,11 @@ mkDerivation rec {
>      hash = "sha256-XZ+fRl3CPCIFu3nHeMTLibwwFBlG/cWpKJlI58hTAuU=";
>    };
>  
> +  postPatch = ''

Is this needed? The program is not able to search the PATH for dwg2dxf?
