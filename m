From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-music-kontrollers: init
Date: Wed, 09 Mar 2022 14:29:14 +0000
Message-ID: <106822.rc822706500@nixpkgs.nixlore.dev>
In-Reply-To: <106822.rc822136702@nixpkgs.nixlore.dev>
References: <106822@nixpkgs.nixlore.dev> <106822.rc822136702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106822#discussion_r822706500
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23108,7 +23108,18 @@ in
>  
>    espeakedit = callPackage ../applications/audio/espeak/edit.nix { };
>  
> -  eteroj.lv2 = libsForQt5.callPackage ../applications/audio/eteroj.lv2 { };

Done.
To reduce duplicate code, I used my patchmatrix, and made an alias for yours.
Would you be interested in co-maintaining the whole of open-music-kontrollers?
