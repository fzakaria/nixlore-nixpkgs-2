From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-server: 4.14.0 -> 4.14.1
Date: Mon, 26 Jun 2023 20:50:51 +0000
Message-ID: <240001.rc1242753466@nixpkgs.nixlore.dev>
In-Reply-To: <240001.patch.d2e49342c1fd@nixpkgs.nixlore.dev>
References: <240001@nixpkgs.nixlore.dev> <240001.patch.d2e49342c1fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240001#discussion_r1242753466
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/code-server/default.nix b/pkgs/servers/code-server/default.nix
> @@ -55,18 +55,19 @@ let
>      ln -s -f ${esbuild'}/bin/esbuild ${path}/node_modules/esbuild/bin/esbuild
>    '';
>  
> -  commit = "2798322b03e7f446f59c5142215c11711ed7a427";
> +  # Todo: find a way to get this commit from `src` ?
> +  commit = "70aa1b77226ea40e5d661103de7b354f742a76df";

@code-asher Can you give me some indication on how to get this commit ?

I took the one corresponding to the tag, but is it the proper way ?
