From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] victor-mono: 1.5.2 -> 1.5.3
Date: Thu, 23 Jun 2022 11:23:29 +0000
Message-ID: <176066.rc904902839@nixpkgs.nixlore.dev>
In-Reply-To: <176066.patch.a86c78d0616a@nixpkgs.nixlore.dev>
References: <176066@nixpkgs.nixlore.dev> <176066.patch.a86c78d0616a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176066#discussion_r904902839
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/victor-mono/default.nix b/pkgs/data/fonts/victor-mono/default.nix
> @@ -1,10 +1,11 @@
> [...]
>  
>  let
> -  version = "1.5.2";
> +  version = "1.5.3";
>  in
>  fetchzip {
>    name = "victor-mono-${version}";
> +  stripRoot = false;

Is this necessary? Or is it a leftover from testing?
