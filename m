From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions: move underscore-prefixed extension identifiers to quoted ones
Date: Fri, 07 Oct 2022 10:26:21 +0000
Message-ID: <191229.rc989938409@nixpkgs.nixlore.dev>
In-Reply-To: <191229.rc989934489@nixpkgs.nixlore.dev>
References: <191229@nixpkgs.nixlore.dev> <191229.rc989934489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191229#discussion_r989938409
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

I don’t understand. Removing that bracket would be a syntax error.
