From: "priegger" <priegger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] deno: 1.5.3 -> 1.5.4 -> 1.6.0 -> 1.6.1 -> 1.6.2 -> 1.6.3
Date: Wed, 16 Dec 2020 10:17:20 +0000
Message-ID: <104674.rc544176871@nixpkgs.nixlore.dev>
In-Reply-To: <104674.patch.40ce61a7b896@nixpkgs.nixlore.dev>
References: <104674@nixpkgs.nixlore.dev> <104674.patch.40ce61a7b896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104674#discussion_r544176871
X-GitHub-Login: priegger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/deno/default.nix b/pkgs/development/web/deno/default.nix
> @@ -58,8 +58,8 @@ rustPlatform.buildRustPackage rec {
> 
>      installShellCompletion --cmd deno \
>        --bash <($out/bin/deno completions bash) \
> -      --fish <($out/bin/deno completions fish) \
> -      --zsh <($out/bin/deno completions zsh)
> +      --zsh <($out/bin/deno completions zsh) \
> +      --fish <($out/bin/deno completions fish)

I guess this part can be reverted, right?
