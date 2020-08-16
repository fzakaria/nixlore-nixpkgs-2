From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmenu: init at 4.3.1
Date: Sun, 16 Aug 2020 10:20:58 +0000
Message-ID: <94095.rc471094478@nixpkgs.nixlore.dev>
In-Reply-To: <94095.patch.c123e2157deb@nixpkgs.nixlore.dev>
References: <94095@nixpkgs.nixlore.dev> <94095.patch.c123e2157deb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94095#discussion_r471094478
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/xmenu/default.nix b/pkgs/applications/misc/xmenu/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, fetchgit, libX11, libXft, imlib2 }:
> +
> +{

Does this work? I think you’ve missed `stdenv.mkDerivation`.
