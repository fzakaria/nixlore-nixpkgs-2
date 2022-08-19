From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nss: drop multiple patches
Date: Fri, 19 Aug 2022 09:20:30 +0000
Message-ID: <187357.rc949992884@nixpkgs.nixlore.dev>
In-Reply-To: <187357.patch.0badc2389af6@nixpkgs.nixlore.dev>
References: <187357@nixpkgs.nixlore.dev> <187357.patch.0badc2389af6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187357#discussion_r949992884
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nss/generic.nix b/pkgs/development/libraries/nss/generic.nix
> @@ -45,13 +40,6 @@ stdenv.mkDerivation rec {
>    propagatedBuildInputs = [ nspr ];
>  
>    prePatch = ''

This should really be moved all to postPatch otherwise some patches might not apply.
