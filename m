From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: add defaultMimeTypes option
Date: Tue, 07 Mar 2023 16:27:59 +0000
Message-ID: <209184.rc1128154436@nixpkgs.nixlore.dev>
In-Reply-To: <209184.patch.5eb5d881a49c@nixpkgs.nixlore.dev>
References: <209184@nixpkgs.nixlore.dev> <209184.patch.5eb5d881a49c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209184#discussion_r1128154436
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -529,6 +527,18 @@ in
>          '';
>        };
>  
> +      defaultMimeTypes = mkOption {
> +        type = types.str;

`type` should IMHO be `types.path`.
