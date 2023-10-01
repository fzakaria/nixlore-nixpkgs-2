From: "dundargoc" <dundargoc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] refactor: clean up neovim file
Date: Sun, 01 Oct 2023 15:10:41 +0000
Message-ID: <258407.rc1342149269@nixpkgs.nixlore.dev>
In-Reply-To: <258407.rc1342142033@nixpkgs.nixlore.dev>
References: <258407@nixpkgs.nixlore.dev> <258407.rc1342142033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258407#discussion_r1342149269
X-GitHub-Login: dundargoc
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

I don't think it's possible to run tests with external busted at the moment. Still, that will probably be fixed later on so I it should probably stay. The others I don't think are needed at all.
