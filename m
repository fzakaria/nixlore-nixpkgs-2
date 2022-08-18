From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flyctl: add "fly" alias
Date: Thu, 18 Aug 2022 10:19:50 +0000
Message-ID: <187247.rc948952314@nixpkgs.nixlore.dev>
In-Reply-To: <187247.patch.6ff0b472f7fa@nixpkgs.nixlore.dev>
References: <187247@nixpkgs.nixlore.dev> <187247.patch.6ff0b472f7fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187247#discussion_r948952314
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/flyctl/default.nix b/pkgs/development/web/flyctl/default.nix
> @@ -42,6 +42,7 @@ buildGoModule rec {
>        --bash <($out/bin/flyctl completion bash) \
>        --fish <($out/bin/flyctl completion fish) \
>        --zsh <($out/bin/flyctl completion zsh)
> +     ln -s $out/bin/flyctl $out/bin/fly

indentation
```suggestion
    ln -s $out/bin/flyctl $out/bin/fly
```
