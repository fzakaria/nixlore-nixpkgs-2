From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: convert patchPhase to postPatch
Date: Sun, 11 Sep 2022 15:07:35 +0000
Message-ID: <190790.rc967843725@nixpkgs.nixlore.dev>
In-Reply-To: <190790@nixpkgs.nixlore.dev>
References: <190790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190790#discussion_r967843725
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/wine/builder-wow.sh b/pkgs/applications/emulators/wine/builder-wow.sh
> @@ -5,7 +5,7 @@ preFlags="${configureFlags}"
>  
>  unpackPhase
>  cd $TMP/$sourceRoot
> -patchPhase
> +postPatch

This is a builder, so it shouldn't have patchPhase swapped for postPatch.
