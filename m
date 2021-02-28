From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-direnv: fix NIX_BIN_PREFIX substitution in built direnvrc
Date: Sun, 28 Feb 2021 08:18:33 +0000
Message-ID: <114622.rc584257854@nixpkgs.nixlore.dev>
In-Reply-To: <114622.rc584257615@nixpkgs.nixlore.dev>
References: <114622@nixpkgs.nixlore.dev> <114622.rc584257615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114622#discussion_r584257854
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nix-direnv/default.nix b/pkgs/tools/misc/nix-direnv/default.nix
> @@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
>    # getting sourced, not executed:
>    postPatch = ''
>      substituteInPlace direnvrc \

Also see https://github.com/nix-community/nix-direnv/blob/aca3a321457ef6109b7afbca4faf32d6e35e239e/default.nix#L10
