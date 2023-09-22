From: "sudosubin" <sudosubin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bob: add completion
Date: Fri, 22 Sep 2023 00:48:36 +0000
Message-ID: <256341.rc1333744533@nixpkgs.nixlore.dev>
In-Reply-To: <256341.rc1333608845@nixpkgs.nixlore.dev>
References: <256341@nixpkgs.nixlore.dev> <256341.rc1333608845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256341#discussion_r1333744533
X-GitHub-Login: sudosubin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bob/default.nix b/pkgs/development/tools/build-managers/bob/default.nix
> @@ -17,6 +17,14 @@ buildGoModule rec {
>  
>    excludedPackages = [ "example/server-db" "test/e2e" "tui-example" ];
>  
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  postInstall = ''

thansk for the suggestion. I didn't know how to safely wrap the script for cross-compile.
