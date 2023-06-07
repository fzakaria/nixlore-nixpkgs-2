From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] furtherance: 1.7.0 -> 1.8.0
Date: Wed, 07 Jun 2023 16:04:55 +0000
Message-ID: <236384.rc1221852964@nixpkgs.nixlore.dev>
In-Reply-To: <236384.rc1221852189@nixpkgs.nixlore.dev>
References: <236384@nixpkgs.nixlore.dev> <236384.rc1221852189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236384#discussion_r1221852964
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/furtherance/default.nix b/pkgs/applications/misc/furtherance/default.nix
> @@ -4,21 +4,21 @@
>  , dbus, gtk4, sqlite
>  }:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {

Here's an example of derivation using it: https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/typesetting/typst/default.nix
