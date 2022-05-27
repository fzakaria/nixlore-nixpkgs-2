From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ejson: 1.2.1 -> 1.3.3
Date: Fri, 27 May 2022 16:09:50 +0000
Message-ID: <174913.rc883754235@nixpkgs.nixlore.dev>
In-Reply-To: <174913.patch.91473f20c477@nixpkgs.nixlore.dev>
References: <174913@nixpkgs.nixlore.dev> <174913.patch.91473f20c477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174913#discussion_r883754235
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ejson/default.nix b/pkgs/development/tools/ejson/default.nix
> @@ -1,32 +1,32 @@
> [...]
>    # set HOME, otherwise bundler will insert stuff in the manpages
>    postBuild = ''
> -    cd go/src/$goPackagePath
> -    HOME=$PWD make man
> +    HOME=$PWD make man SHELL=$SHELL
>    '';
>  
>    postInstall = ''

platforms.unix can be removed.
