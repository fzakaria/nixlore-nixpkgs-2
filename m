From: "bezmuth" <bezmuth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Move most ocamlPackages to cmdLiner_1_1
Date: Tue, 02 Aug 2022 07:18:13 +0000
Message-ID: <184394.rc935199143@nixpkgs.nixlore.dev>
In-Reply-To: <184394.rc934418888@nixpkgs.nixlore.dev>
References: <184394@nixpkgs.nixlore.dev> <184394.rc934418888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184394#discussion_r935199143
X-GitHub-Login: bezmuth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ligo/default.nix b/pkgs/development/compilers/ligo/default.nix
> @@ -93,5 +96,6 @@ coq.ocamlPackages.buildDunePackage rec {
>      license = licenses.mit;
>      platforms = [ "x86_64-linux" ];
>      maintainers = with maintainers; [ ulrikstrid ];
> +    broken = true;

Apologies on this, I marked it as broken when testing other packages, I'll fix this up asap.
