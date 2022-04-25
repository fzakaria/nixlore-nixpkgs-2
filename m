From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonInterpreters.graalpython37: remove
Date: Mon, 25 Apr 2022 16:52:52 +0000
Message-ID: <170288.rc857835840@nixpkgs.nixlore.dev>
In-Reply-To: <170288.rc857832598@nixpkgs.nixlore.dev>
References: <170288@nixpkgs.nixlore.dev> <170288.rc857832598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170288#discussion_r857835840
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/graalpython/default.nix b/pkgs/development/interpreters/python/graalpython/default.nix
> @@ -1,21 +0,0 @@
> [...]
> -, self
> -}:
> -
> -let
> -  passthru = passthruFun {
> -    inherit self packageOverrides;
> -    implementation = "graal";
> -    sourceVersion = graalvm8.version;

Before:

```
nix-repl> legacyPackages.x86_64-linux.pythonInterpreters.graalpython37
error: graalvm8-ce has been removed by upstream
```
