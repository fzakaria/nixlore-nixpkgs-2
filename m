From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Vala updates 2022-01-09
Date: Mon, 10 Jan 2022 12:29:51 +0000
Message-ID: <154239.rc781149726@nixpkgs.nixlore.dev>
In-Reply-To: <154239.rc780889222@nixpkgs.nixlore.dev>
References: <154239@nixpkgs.nixlore.dev> <154239.rc780889222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154239#discussion_r781149726
X-GitHub-Login: jtojnar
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

The goal was to avoid having to maintain the patch ourselves. But in the end we had to because openembedded was too slow.
