From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grpc: 1.47.0 -> 1.48.0
Date: Wed, 27 Jul 2022 02:42:28 +0000
Message-ID: <182157.rc930567480@nixpkgs.nixlore.dev>
In-Reply-To: <182157.rc925253918@nixpkgs.nixlore.dev>
References: <182157@nixpkgs.nixlore.dev> <182157.rc925253918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182157#discussion_r930567480
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/grpc/default.nix b/pkgs/development/libraries/grpc/default.nix
> @@ -20,15 +20,15 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "grpc";
> -  version = "1.47.0"; # N.B: if you change this, please update:
> +  version = "1.48.0"; # N.B: if you change this, please update:

I am not really sure then that this should be merged yet. It looks like we need to wait until the downstream Python projects are updated.

@jonringer was the last one to update that comment in de9249f9dac6a824793b5dd8d19c46c5e53f2422.
