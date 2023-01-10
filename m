From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deterministic-uname: init
Date: Tue, 10 Jan 2023 22:16:28 +0000
Message-ID: <210102.rc1066399266@nixpkgs.nixlore.dev>
In-Reply-To: <210102.rc1066372551@nixpkgs.nixlore.dev>
References: <210102@nixpkgs.nixlore.dev> <210102.rc1066372551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210102#discussion_r1066399266
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgtop/default.nix b/pkgs/development/libraries/libgtop/default.nix
> @@ -26,6 +27,7 @@ stdenv.mkDerivation rec {
>      perl
>      gettext
>      gobject-introspection
> +    fake-uname

Maybe `fake-uname` should be called `deterministic-uname` or `uname-deterministic`.
