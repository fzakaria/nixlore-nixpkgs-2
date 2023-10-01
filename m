From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] refactor: clean up neovim file
Date: Sun, 01 Oct 2023 14:10:58 +0000
Message-ID: <258407.rc1342142033@nixpkgs.nixlore.dev>
In-Reply-To: <258407.patch.858c210661d7@nixpkgs.nixlore.dev>
References: <258407@nixpkgs.nixlore.dev> <258407.patch.858c210661d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258407#discussion_r1342142033
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/default.nix b/pkgs/applications/editors/neovim/default.nix
> @@ -18,16 +18,8 @@
>  let
>    requiredLuaPkgs = ps: (with ps; [
>      lpeg
> -    luabitop
> -    mpack
>    ] ++ lib.optionals doCheck [

this is a dead branch since it's not used in nixpkgs but I keep it as maintainer to help debug stuff. We do use busted at least in the code so I dont think we should remove it ? or is the system busted completely ignored even when available ? kinda makes me sad but as it concerns tests, it's less of an issue
