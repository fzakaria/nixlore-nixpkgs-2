From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deterministic-uname: init
Date: Wed, 11 Jan 2023 22:19:54 +0000
Message-ID: <210102.rc1067511495@nixpkgs.nixlore.dev>
In-Reply-To: <210102.rc1066372551@nixpkgs.nixlore.dev>
References: <210102@nixpkgs.nixlore.dev> <210102.rc1066372551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210102#discussion_r1067511495
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgtop/default.nix b/pkgs/development/libraries/libgtop/default.nix
> @@ -26,6 +27,7 @@ stdenv.mkDerivation rec {
>      perl
>      gettext
>      gobject-introspection
> +    fake-uname

chose `deterministic-uname`  and added details as a comment
