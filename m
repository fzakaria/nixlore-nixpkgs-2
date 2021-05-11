From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] broot: 1.3.1 -> 1.4.0
Date: Tue, 11 May 2021 13:51:08 +0000
Message-ID: <122571.rc630186946@nixpkgs.nixlore.dev>
In-Reply-To: <122571.patch.38f289db3308@nixpkgs.nixlore.dev>
References: <122571@nixpkgs.nixlore.dev> <122571.patch.38f289db3308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122571#discussion_r630186946
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/broot/default.nix b/pkgs/tools/misc/broot/default.nix
> @@ -7,30 +7,36 @@
> [...]
>    nativeBuildInputs = [
>      makeWrapper
>      installShellFiles
> +    pkg-config
>    ];
>  
> -  buildInputs = lib.optionals stdenv.isDarwin [
> +  buildInputs = [ oniguruma libgit2 ] ++ lib.optionals stdenv.isDarwin [

Please use alphabetical order.
