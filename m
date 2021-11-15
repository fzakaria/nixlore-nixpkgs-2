From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jpsxdec: init at 1.05
Date: Mon, 15 Nov 2021 14:20:33 +0000
Message-ID: <144454.rc749369140@nixpkgs.nixlore.dev>
In-Reply-To: <144454.rc742094560@nixpkgs.nixlore.dev>
References: <144454@nixpkgs.nixlore.dev> <144454.rc742094560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144454#discussion_r749369140
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/jpsxdec/default.nix b/pkgs/tools/games/jpsxdec/default.nix
> @@ -0,0 +1,80 @@
> +{ stdenv
> +, lib
> +, fetchFromGitHub
> +, jdk
> +, jre ? jdk

@SuperSandro2000 thoughts?
