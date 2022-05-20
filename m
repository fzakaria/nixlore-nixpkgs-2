From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: add enableParallelBuilding's to bootstrap packages so hashes stay the same
Date: Fri, 20 May 2022 06:02:18 +0000
Message-ID: <172962.rc877761520@nixpkgs.nixlore.dev>
In-Reply-To: <172962.patch.1d44ac176ce6@nixpkgs.nixlore.dev>
References: <172962@nixpkgs.nixlore.dev> <172962.patch.1d44ac176ce6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172962#discussion_r877761520
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/perl-modules/generic/default.nix b/pkgs/development/perl-modules/generic/default.nix
> @@ -5,6 +5,7 @@
>  , outputs ? [ "out" "devdoc" ]
>  , src ? null
>  
> +, enableParallelBuilding ? true

Does this enable parallel building for perl pkgs by default?
