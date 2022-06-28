From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] profiles/minimal: reduce size
Date: Tue, 28 Jun 2022 09:24:59 +0000
Message-ID: <173661.rc908254627@nixpkgs.nixlore.dev>
In-Reply-To: <173661.patch.362d351845c7@nixpkgs.nixlore.dev>
References: <173661@nixpkgs.nixlore.dev> <173661.patch.362d351845c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173661#discussion_r908254627
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/minimal.nix b/nixos/modules/profiles/minimal.nix
> @@ -13,7 +13,17 @@ with lib;
>  
>    documentation.enable = mkDefault false;
>  
> +  documentation.doc.enable = mkDefault false;
> +
> +  documentation.info.enable = mkDefault false;
> +
> +  documentation.man.enable = mkDefault false;

man pages are not that big to be honest and not having any help can be quite annoying.
