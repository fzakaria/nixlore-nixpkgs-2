From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Xserver exclude packages
Date: Mon, 11 Apr 2022 13:06:26 +0000
Message-ID: <168194.rc847305872@nixpkgs.nixlore.dev>
In-Reply-To: <168194.rc847296855@nixpkgs.nixlore.dev>
References: <168194@nixpkgs.nixlore.dev> <168194.rc847296855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168194#discussion_r847305872
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
> @@ -181,6 +181,13 @@ in
>          '';
>        };
>  
> +      excludePackages = mkOption {

Right, sorry, I must have been looking to a wrong file.
