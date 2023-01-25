From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions: move underscore-prefixed extension identifiers to quoted ones
Date: Wed, 25 Jan 2023 12:51:38 +0000
Message-ID: <191229.rc1086600162@nixpkgs.nixlore.dev>
In-Reply-To: <191229.rc1083824270@nixpkgs.nixlore.dev>
References: <191229@nixpkgs.nixlore.dev> <191229.rc1083824270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191229#discussion_r1086600162
X-GitHub-Login: schuelermine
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
>      # aliases

Ah, I see.
I’ve done so now.
