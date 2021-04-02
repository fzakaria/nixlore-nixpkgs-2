From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packer: migrate to buildGoModule
Date: Fri, 02 Apr 2021 15:31:27 +0000
Message-ID: <118248.rc606289031@nixpkgs.nixlore.dev>
In-Reply-To: <118248.rc605817807@nixpkgs.nixlore.dev>
References: <118248@nixpkgs.nixlore.dev> <118248.rc605817807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118248#discussion_r606289031
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/packer/default.nix b/pkgs/development/tools/packer/default.nix
> @@ -1,25 +1,26 @@
> [...]
> +
>    buildFlagsArray = [ "-ldflags=-s -w" ];
>  
>    nativeBuildInputs = [ installShellFiles ];
>  
>    postInstall = ''
> -    installShellCompletion --zsh go/src/${goPackagePath}/contrib/zsh-completion/_packer
> +    installShellCompletion --zsh contrib/zsh-completion/_packer

I think I was looking into cryptomator results.
