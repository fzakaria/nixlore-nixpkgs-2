From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Yggdrasil manual section
Date: Sat, 30 May 2020 18:58:04 +0000
Message-ID: <89209.rc432878771@nixpkgs.nixlore.dev>
In-Reply-To: <89209.patch.e4a5d4edbb32@nixpkgs.nixlore.dev>
References: <89209@nixpkgs.nixlore.dev> <89209.patch.e4a5d4edbb32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89209#discussion_r432878771
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/yggdrasil.nix b/nixos/modules/services/networking/yggdrasil.nix
> @@ -195,5 +195,8 @@ in {
>      # Make yggdrasilctl available on the command line.
>      environment.systemPackages = [ cfg.package ];
>    });
> -  meta.maintainers = with lib.maintainers; [ gazally ehmry ];
> +  meta = {
> +    doc = ./yggdrasil.xml;

Not sure if this is accepted in nixpkgs, as opposed to placing the docs in `doc`.

Does this eventually end up in the manual?
