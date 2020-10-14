From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] portmod: init at 2.0_beta7
Date: Wed, 14 Oct 2020 13:00:34 +0000
Message-ID: <98093.rc504656603@nixpkgs.nixlore.dev>
In-Reply-To: <98093.rc504054706@nixpkgs.nixlore.dev>
References: <98093@nixpkgs.nixlore.dev> <98093.rc504054706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98093#discussion_r504656603
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/portmod/tr-patcher.nix b/pkgs/games/portmod/tr-patcher.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, fetchurl, fetchzip, jre, makeWrapper }:
> +let
> +	translation-file = fetchurl {

I don't understand. Is that typing error or a sed script ?
