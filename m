From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcr: pull upstream fix for meson-0.60
Date: Sun, 20 Mar 2022 14:41:32 +0000
Message-ID: <164945.rc830626678@nixpkgs.nixlore.dev>
In-Reply-To: <164945.rc830614548@nixpkgs.nixlore.dev>
References: <164945@nixpkgs.nixlore.dev> <164945.rc830614548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164945#discussion_r830626678
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gcr/default.nix b/pkgs/development/libraries/gcr/default.nix
> @@ -34,6 +35,14 @@ stdenv.mkDerivation rec {
>      sha256 = "CQn8SeqK1IMtJ1ZP8v0dxmZpbioHxzlBxIgp5gVy2gE=";
>    };
>  
> +  patches = [
> +    (fetchpatch {

Added the link to upstream change.
