From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatbuffers: pull pending upstream fix for gcc-12
Date: Mon, 22 Nov 2021 07:55:41 +0000
Message-ID: <146930.rc754020533@nixpkgs.nixlore.dev>
In-Reply-To: <146930.rc753862945@nixpkgs.nixlore.dev>
References: <146930@nixpkgs.nixlore.dev> <146930.rc753862945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146930#discussion_r754020533
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/flatbuffers/generic.nix b/pkgs/development/libraries/flatbuffers/generic.nix
> @@ -1,6 +1,7 @@
>  { lib
>  , stdenv
>  , fetchFromGitHub
> +, fetchpatch

Good catch! Removed.
