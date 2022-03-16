From: "lockejan" <lockejan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mob: fix optional withSpeech under darwin
Date: Wed, 16 Mar 2022 16:05:19 +0000
Message-ID: <164371.rc828191457@nixpkgs.nixlore.dev>
In-Reply-To: <164371.rc827958886@nixpkgs.nixlore.dev>
References: <164371@nixpkgs.nixlore.dev> <164371.rc827958886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164371#discussion_r828191457
X-GitHub-Login: lockejan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mob/default.nix b/pkgs/applications/misc/mob/default.nix
> @@ -1,7 +1,7 @@
>  { lib
>  , buildGoPackage
>  , fetchFromGitHub
> -
> +, stdenv
>  , withSpeech ? true

Hmm, okay, if this works => convinced.
