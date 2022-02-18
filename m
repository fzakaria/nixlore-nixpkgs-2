From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buf: 1.0.0-rc12 -> 1.0.0
Date: Fri, 18 Feb 2022 08:06:03 +0000
Message-ID: <160546.rc809757854@nixpkgs.nixlore.dev>
In-Reply-To: <160546.patch.7d57438b809b@nixpkgs.nixlore.dev>
References: <160546@nixpkgs.nixlore.dev> <160546.patch.7d57438b809b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160546#discussion_r809757854
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/buf/default.nix b/pkgs/development/tools/buf/default.nix
> @@ -55,9 +59,9 @@ buildGoModule rec {
> [...]
>      # Completions
>      installShellCompletion --cmd buf \
> -      --bash <($GOPATH/bin/buf bash-completion) \
> -      --fish <($GOPATH/bin/buf fish-completion) \
> -      --zsh <($GOPATH/bin/buf zsh-completion)
> +      --bash <($GOPATH/bin/buf completion bash) \
> +      --fish <($GOPATH/bin/buf completion fish) \
> +      --zsh <($GOPATH/bin/buf completion zsh)

indeed matches the manpages, haven't tested
