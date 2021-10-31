From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hunter: remove
Date: Sun, 31 Oct 2021 20:47:12 +0000
Message-ID: <143719.rc739874114@nixpkgs.nixlore.dev>
In-Reply-To: <143719.patch.58062db64e95@nixpkgs.nixlore.dev>
References: <143719@nixpkgs.nixlore.dev> <143719.patch.58062db64e95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143719#discussion_r739874114
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16795,10 +16795,6 @@ with pkgs;
>  
>    hunspellWithDicts = dicts: callPackage ../development/libraries/hunspell/wrapper.nix { inherit dicts; };
>  
> -  hunter = callPackage ../applications/misc/hunter {

An aliases should have been added for this @happysalada @fufexan
