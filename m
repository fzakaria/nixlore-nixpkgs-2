From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] desync: 0.4.0 -> 0.9.0
Date: Wed, 30 Dec 2020 06:44:54 +0000
Message-ID: <106403.rc549953661@nixpkgs.nixlore.dev>
In-Reply-To: <106403.patch.4f8057ec837d@nixpkgs.nixlore.dev>
References: <106403@nixpkgs.nixlore.dev> <106403.patch.4f8057ec837d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106403#discussion_r549953661
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sync/desync/default.nix b/pkgs/applications/networking/sync/desync/default.nix
> @@ -1,20 +1,21 @@
> [...]
> +{ stdenv, buildGoModule, fetchFromGitHub }:
>  
> -buildGoPackage rec {
> +buildGoModule rec {
>    pname = "desync";
> -  version = "0.4.0";
> +  version = "0.9.0";
>    rev = "v${version}";

This has no use here IMO. Could you put it as is in the arguments to `fetchFromGitHub`?
