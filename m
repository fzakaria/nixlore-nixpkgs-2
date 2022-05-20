From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: add enableParallelBuilding's to bootstrap packages so hashes stay the same
Date: Fri, 20 May 2022 14:47:00 +0000
Message-ID: <172962.rc878236304@nixpkgs.nixlore.dev>
In-Reply-To: <172962.rc877761520@nixpkgs.nixlore.dev>
References: <172962@nixpkgs.nixlore.dev> <172962.rc877761520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172962#discussion_r878236304
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/perl-modules/generic/default.nix b/pkgs/development/perl-modules/generic/default.nix
> @@ -5,6 +5,7 @@
>  , outputs ? [ "out" "devdoc" ]
>  , src ? null
>  
> +, enableParallelBuilding ? true

it does nothing.

i changed it to false and added a comment
