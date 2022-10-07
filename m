From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions: move underscore-prefixed extension identifiers to quoted ones
Date: Fri, 07 Oct 2022 10:21:27 +0000
Message-ID: <191229.rc989934489@nixpkgs.nixlore.dev>
In-Reply-To: <191229.patch.1f3df0b8f165@nixpkgs.nixlore.dev>
References: <191229@nixpkgs.nixlore.dev> <191229.patch.1f3df0b8f165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191229#discussion_r989934489
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -2750,7 +2754,7 @@ let
>            license = lib.licenses.mit;
>          };
>        };
> -    };
> +    });
>  
>    aliases = self: super: {

I think we already have some alias support here.
