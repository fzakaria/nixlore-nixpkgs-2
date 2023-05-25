From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onmetal-image: unstable-2022-09-28 -> 0.1.1
Date: Thu, 25 May 2023 08:54:46 +0000
Message-ID: <233722.rc1205207921@nixpkgs.nixlore.dev>
In-Reply-To: <233722.patch.2e824d9b9679@nixpkgs.nixlore.dev>
References: <233722@nixpkgs.nixlore.dev> <233722.patch.2e824d9b9679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233722#discussion_r1205207921
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/onmetal-image/default.nix b/pkgs/tools/virtualization/onmetal-image/default.nix
> @@ -26,10 +24,10 @@ buildGoModule rec {
> [...]
>      mv $out/bin/cmd $out/bin/onmetal-image
> 
> -   installShellCompletion --cmd onmetal-image \
> -     --bash <($out/bin/onmetal-image completion bash) \
> -     --fish <($out/bin/onmetal-image completion fish) \
> -     --zsh <($out/bin/onmetal-image completion zsh)
> +    installShellCompletion --cmd onmetal-image \
> +      --bash <($out/bin/onmetal-image completion bash) \

I guess it's not cross-friendly, but anyway.
