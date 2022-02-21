From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_passerine:_0.9.2_=E2=86=92_0.9.3?=
Date: Mon, 21 Feb 2022 07:59:11 +0000
Message-ID: <147821.rc810857792@nixpkgs.nixlore.dev>
In-Reply-To: <147821.rc810854409@nixpkgs.nixlore.dev>
References: <147821@nixpkgs.nixlore.dev> <147821.rc810854409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147821#discussion_r810857792
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/passerine/default.nix b/pkgs/development/compilers/passerine/default.nix
> @@ -2,16 +2,16 @@
> [...]
> -  version = "0.9.2";
> +  version = "0.9.3";
>  
>    src = fetchFromGitHub {
>      owner = "vrtbl";
>      repo = "passerine";
> -    rev = "dd8a6f5efc5dcb03d45b102f61cc8a50d46e8e98";
> -    sha256 = "sha256-/QzqKLkxAVqvTY4Uft1qk7nJat6nozykB/4X1YGqu/I=";

It is a [Subresource Integrity (SRI)](https://www.w3.org/TR/SRI/) hash, where the hashing algo is part of the hash representation. The second part is the actual hash in base64.

SRI hashes are supported by many fetchers in the nix ecosystem now. But not all! `fetchpatch` is a notable exception at this point in time.
