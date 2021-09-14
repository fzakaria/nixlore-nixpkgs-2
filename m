From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad: Allow opening .dwg files
Date: Tue, 14 Sep 2021 22:01:45 +0000
Message-ID: <137638.rc708676061@nixpkgs.nixlore.dev>
In-Reply-To: <137638.rc708462684@nixpkgs.nixlore.dev>
References: <137638@nixpkgs.nixlore.dev> <137638.rc708462684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137638#discussion_r708676061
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

Sandboxing. Yeah, makes sense. Indeed I would suggest wrapProgram - or the QT equivalent, as you did.
