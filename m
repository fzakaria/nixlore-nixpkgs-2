From: "mikroskeem" <mikroskeem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mimalloc: don't build shared libraries in static build
Date: Sun, 24 Apr 2022 13:01:25 +0000
Message-ID: <170042.rc857123114@nixpkgs.nixlore.dev>
In-Reply-To: <170042.rc857121452@nixpkgs.nixlore.dev>
References: <170042@nixpkgs.nixlore.dev> <170042.rc857121452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170042#discussion_r857123114
X-GitHub-Login: mikroskeem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mimalloc/default.nix b/pkgs/development/libraries/mimalloc/default.nix
> @@ -1,6 +1,7 @@
>  { lib, stdenv, fetchFromGitHub, cmake, ninja
>  , fetchpatch
>  , secureBuild ? false
> +, overrideMalloc ? null

I really messed up with this review, sorry. Yes I meant to put `true` actually here.
