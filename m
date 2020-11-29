From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dart: Add update script; update versions
Date: Sun, 29 Nov 2020 01:53:55 +0000
Message-ID: <105311.rc532129930@nixpkgs.nixlore.dev>
In-Reply-To: <105311.patch.73381decdce4@nixpkgs.nixlore.dev>
References: <105311@nixpkgs.nixlore.dev> <105311.patch.73381decdce4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105311#discussion_r532129930
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/dart/default.nix b/pkgs/development/interpreters/dart/default.nix
> @@ -113,7 +48,7 @@ stdenv.mkDerivation {
>        with C-style syntax. It offers compilation to JavaScript, interfaces,
>        mixins, abstract classes, reified generics, and optional typing.
>      '';
> -    platforms = [ "x86_64-linux" "i686-linux" "aarch64-linux" "x86_64-darwin" ];

Did dart drop darwin support or do you lack a darwin machine? I could provide build support and some general knowledge about nixpkgs and darwin but not dart.
