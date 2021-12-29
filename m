From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goredo: init at 1.21.0
Date: Wed, 29 Dec 2021 10:22:55 +0000
Message-ID: <141769.rc776254116@nixpkgs.nixlore.dev>
In-Reply-To: <141769.patch.4b960ba99593@nixpkgs.nixlore.dev>
References: <141769@nixpkgs.nixlore.dev> <141769.patch.4b960ba99593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141769#discussion_r776254116
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/goredo/default.nix b/pkgs/development/tools/build-managers/goredo/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  outputs = [ "out" "info" ];
> +
> +  meta = with lib; {
> +    description = "djb's redo, a system for building files from source files. Written in Go";
> +    homepage = "https://www.goredo.cypherpunks.ru";
> +    license = licenses.gpl3;
> +    platforms = platforms.linux ++ platforms.darwin;

```suggestion
```
default should not be repeated.
