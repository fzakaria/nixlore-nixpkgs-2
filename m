From: "tanneberger" <tanneberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Listmonk fixing wrong types
Date: Thu, 07 Sep 2023 10:51:45 +0000
Message-ID: <253000.rc1318432370@nixpkgs.nixlore.dev>
In-Reply-To: <253000.rc1317712804@nixpkgs.nixlore.dev>
References: <253000@nixpkgs.nixlore.dev> <253000.rc1317712804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253000#discussion_r1318432370
X-GitHub-Login: tanneberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/listmonk.nix b/nixos/modules/services/mail/listmonk.nix
> @@ -54,7 +54,7 @@ let
>  
>        smtp = mkOption {
>          type = listOf (submodule {
> -          freeformType = with types; attrsOf (oneOf [ str int bool ]);
> +          freeformType = with types; attrs;

done
