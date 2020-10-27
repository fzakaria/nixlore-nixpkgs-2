From: "luc65r" <luc65r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fasmg: init at j27m
Date: Tue, 27 Oct 2020 19:58:15 +0000
Message-ID: <101868.rc512992199@nixpkgs.nixlore.dev>
In-Reply-To: <101868.rc512982557@nixpkgs.nixlore.dev>
References: <101868@nixpkgs.nixlore.dev> <101868.rc512982557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101868#discussion_r512992199
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/fasmg/bin.nix b/pkgs/development/compilers/fasmg/bin.nix
> @@ -0,0 +1,25 @@
> +{ stdenvNoCC, fetchzip }:
> +
> +stdenvNoCC.mkDerivation rec {

I could remove fasmg-bin from `all-packages.nix` and `fasmg/bin.nix`, and just use a `let in` in `fasmg/default.nix`.
Would it be better?
