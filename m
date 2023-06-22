From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: gobject-introspection from buildInputs to nativeBuildInputs
Date: Thu, 22 Jun 2023 12:39:01 +0000
Message-ID: <239191.rc1238469613@nixpkgs.nixlore.dev>
In-Reply-To: <239191@nixpkgs.nixlore.dev>
References: <239191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239191#discussion_r1238469613
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/overrides/default.nix b/pkgs/development/tools/poetry2nix/poetry2nix/overrides/default.nix
> @@ -1876,8 +1876,8 @@ lib.composeManyExtensions [
>  
>        pygobject = super.pygobject.overridePythonAttrs (
>          old: {
> -          nativeBuildInputs = (old.nativeBuildInputs or [ ]) ++ [ pkg-config ];
> -          buildInputs = (old.buildInputs or [ ]) ++ [ pkgs.glib pkgs.gobject-introspection ];

Again, libgirepository.
