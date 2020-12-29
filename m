From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ultralist: rename from todolist, update
Date: Tue, 29 Dec 2020 03:43:03 +0000
Message-ID: <100447.rc549557092@nixpkgs.nixlore.dev>
In-Reply-To: <100447.patch.33cc60dc3414@nixpkgs.nixlore.dev>
References: <100447@nixpkgs.nixlore.dev> <100447.patch.33cc60dc3414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100447#discussion_r549557092
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ultralist/default.nix b/pkgs/applications/misc/ultralist/default.nix
> @@ -1,21 +1,21 @@
>  { stdenv, buildGoPackage, fetchFromGitHub }:
>  
>  buildGoPackage rec {

Please use buildGoModule.
