From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krusader: add qtbase
Date: Thu, 26 Nov 2020 23:24:51 +0000
Message-ID: <105095.rc531251968@nixpkgs.nixlore.dev>
In-Reply-To: <105095.patch.d7d48db43605@nixpkgs.nixlore.dev>
References: <105095@nixpkgs.nixlore.dev> <105095.patch.d7d48db43605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105095#discussion_r531251968
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/krusader/default.nix b/pkgs/applications/misc/krusader/default.nix
> @@ -1,5 +1,5 @@
>  {
> -  mkDerivation, fetchurl, lib,
> +  mkDerivation, fetchurl, lib, qtbase,

Shouldn't this be used anywhere?
