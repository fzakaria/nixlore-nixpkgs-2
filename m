From: "gazally" <gazally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Yggdrasil manual section
Date: Mon, 08 Jun 2020 22:34:29 +0000
Message-ID: <89209.rc437038216@nixpkgs.nixlore.dev>
In-Reply-To: <89209.rc432878771@nixpkgs.nixlore.dev>
References: <89209@nixpkgs.nixlore.dev> <89209.rc432878771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89209#discussion_r437038216
X-GitHub-Login: gazally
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

I built the manual and verified that the new section is included.  There are other modules which declare their docs this way.  Some examples are: weechat, gitlab, emacs, flatpak.
