From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packer: migrate to buildGoModule
Date: Thu, 01 Apr 2021 17:12:21 +0000
Message-ID: <118248.rc605817807@nixpkgs.nixlore.dev>
In-Reply-To: <118248.patch.2112a55cafa4@nixpkgs.nixlore.dev>
References: <118248@nixpkgs.nixlore.dev> <118248.patch.2112a55cafa4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118248#discussion_r605817807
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

I think this is no longer installed correctly as I can't find it in results.
