From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] refactor: clean up neovim file
Date: Sun, 01 Oct 2023 14:04:12 +0000
Message-ID: <258407.rc1342141040@nixpkgs.nixlore.dev>
In-Reply-To: <258407.patch.858c210661d7@nixpkgs.nixlore.dev>
References: <258407@nixpkgs.nixlore.dev> <258407.patch.858c210661d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258407#discussion_r1342141040
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/default.nix b/pkgs/applications/editors/neovim/default.nix
> @@ -136,7 +119,6 @@ in
>          "-DLUA_PRG=${neovimLuaEnvOnBuild}/bin/luajit"
>        )
>      '' + lib.optionalString stdenv.isDarwin ''

let's remove the whole conditional altogether then
