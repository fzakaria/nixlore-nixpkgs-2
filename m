From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: gobject-introspection from buildInputs to nativeBuildInputs
Date: Thu, 22 Jun 2023 12:37:05 +0000
Message-ID: <239191.rc1238467448@nixpkgs.nixlore.dev>
In-Reply-To: <239191@nixpkgs.nixlore.dev>
References: <239191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239191#discussion_r1238467448
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -177,10 +177,10 @@ with prev;
>    lgi = prev.lgi.overrideAttrs (oa: {
>      nativeBuildInputs = oa.nativeBuildInputs ++ [
>        pkg-config
> +      gobject-introspection
>      ];
>      buildInputs = [
>        glib
> -      gobject-introspection

This likely uses libgirepository as well.
