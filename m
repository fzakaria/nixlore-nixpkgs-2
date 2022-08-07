From: "sielicki" <sielicki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvimpager: unbreak darwin
Date: Sun, 07 Aug 2022 16:33:57 +0000
Message-ID: <185500.rc939692897@nixpkgs.nixlore.dev>
In-Reply-To: <185500.rc939603382@nixpkgs.nixlore.dev>
References: <185500@nixpkgs.nixlore.dev> <185500.rc939603382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185500#discussion_r939692897
X-GitHub-Login: sielicki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nvimpager/default.nix b/pkgs/tools/misc/nvimpager/default.nix
> @@ -32,12 +32,16 @@ stdenv.mkDerivation rec {
>    checkInputs = [ lua51Packages.busted util-linux neovim ];

Done. Thanks.
