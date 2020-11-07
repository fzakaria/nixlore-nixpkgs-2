From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-image-utils: init at 2012-08-08
Date: Sat, 07 Nov 2020 01:15:52 +0000
Message-ID: <102959.rc519075307@nixpkgs.nixlore.dev>
In-Reply-To: <102959.rc518471652@nixpkgs.nixlore.dev>
References: <102959@nixpkgs.nixlore.dev> <102959.rc518471652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102959#discussion_r519075307
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/android-image-utils/default.nix b/pkgs/development/mobile/android-image-utils/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, fetchFromGitHub, autoreconfHook, zlib }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "android-image-utils";
> +  version = "2012-08-08";

It *is* pretty old, true.
It only depends on zlib and that seems to be a pretty a stable library, no?

On the other hand, this looks like a pretty niche package, and it has hardly any documentation, so that might be a reason not to ad it.

I only PR'd it cause I had built it since I needed it, so it was easy enough for me to offer it to the community and let you all decide if it should be in nixpkgs.
