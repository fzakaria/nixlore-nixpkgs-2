From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autogen: add guile-3 support (Gentoo patch)
Date: Sun, 26 Sep 2021 19:06:08 +0000
Message-ID: <139361.rc716246958@nixpkgs.nixlore.dev>
In-Reply-To: <139361.patch.4b0c5402b4a9@nixpkgs.nixlore.dev>
References: <139361@nixpkgs.nixlore.dev> <139361.patch.4b0c5402b4a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139361#discussion_r716246958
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

Where did you see that the next release will support guile 3?
I couldn't find such a commit in the upstream repo.
If there is one, we should fetch it from upstream instead of gentoo IMO.
