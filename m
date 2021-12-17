From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos: turn vmWithBootLoader into option (`nixos-rebuild build-vm`)
Date: Fri, 17 Dec 2021 13:43:54 +0000
Message-ID: <151082.rc771404208@nixpkgs.nixlore.dev>
In-Reply-To: <151082.patch.a2710255c988@nixpkgs.nixlore.dev>
References: <151082@nixpkgs.nixlore.dev> <151082.patch.a2710255c988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151082#discussion_r771404208
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -59,16 +41,11 @@
>  
>                in
>                map addModuleDeclarationFile modules ++ [
> -                {
> +                ({ config, ... }: {

Not needed anymore
