From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Vala updates 2022-01-09
Date: Mon, 10 Jan 2022 13:09:38 +0000
Message-ID: <154239.rc781176768@nixpkgs.nixlore.dev>
In-Reply-To: <154239.rc780889222@nixpkgs.nixlore.dev>
References: <154239@nixpkgs.nixlore.dev> <154239.rc780889222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154239#discussion_r781176768
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/vala/default.nix b/pkgs/development/compilers/vala/default.nix
> @@ -15,19 +15,7 @@ let
>      # header file isn't available at all, but that patch (./gvc-compat.patch)
>      # can be shared between all versions of Vala so far.
>      graphvizPatch =
> -      let
> -        fp = { commit, sha256 }: fetchpatch {

Seems that the patch has been removed in https://github.com/openembedded/openembedded-core/commit/dc4555d3cb6109e57c2dcfcc6713f69e1ef99755. So maybe we have to maintain ourselves if we don't switch to `--disable-valadoc`?
