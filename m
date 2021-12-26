From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncdu: 1.16 -> 2.0
Date: Sun, 26 Dec 2021 09:31:09 +0000
Message-ID: <152163.rc775217317@nixpkgs.nixlore.dev>
In-Reply-To: <152163@nixpkgs.nixlore.dev>
References: <152163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152163#discussion_r775217317
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ncdu/default.nix b/pkgs/tools/misc/ncdu/default.nix
> @@ -24,6 +21,10 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [ ncurses ];
>  
> +  preInstall = ''
> +    export PREFIX=$out

It's nicer to support weird edge-cases :)

```suggestion
    export PREFIX="$out"
```
