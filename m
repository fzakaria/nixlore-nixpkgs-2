From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autogen: add guile-3 support (Gentoo patch)
Date: Sun, 26 Sep 2021 19:41:24 +0000
Message-ID: <139361.rc716251135@nixpkgs.nixlore.dev>
In-Reply-To: <139361.rc716246958@nixpkgs.nixlore.dev>
References: <139361@nixpkgs.nixlore.dev> <139361.rc716246958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139361#discussion_r716251135
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/autogen/default.nix b/pkgs/development/tools/misc/autogen/default.nix
> @@ -28,6 +28,13 @@ stdenv.mkDerivation rec {
>        pname = "31_allow_overriding_AGexe_for_crossbuild";
>        sha256 = "0h9wkc9bqb509knh8mymi43hg6n6sxg2lixvjlchcx7z0j7p8xkf";
>      })
> +    # Next upstream release will contain guile-3 support. We apply non-invasive

Ah, not easy indeed. I think you did the right thing then.
