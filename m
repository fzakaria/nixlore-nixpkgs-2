From: "frederictobiasc" <frederictobiasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mautrix-telegram: 0.14.0 -> 0.14.1, python3Packages.mautrix: 0.19.16 -> 0.20.0
Date: Wed, 05 Jul 2023 19:03:55 +0000
Message-ID: <241134.rc1253515296@nixpkgs.nixlore.dev>
In-Reply-To: <241134.rc1252715245@nixpkgs.nixlore.dev>
References: <241134@nixpkgs.nixlore.dev> <241134.rc1252715245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241134#discussion_r1253515296
X-GitHub-Login: frederictobiasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mautrix-telegram/default.nix b/pkgs/servers/mautrix-telegram/default.nix
> @@ -9,11 +9,19 @@ let
> [...]
>            inherit pname version;
> -          hash = "sha256-7lRoJYhy9c8RxJTW1/7SrNtA36mwIrPcyRMPVNhWJTk=";
> +          hash = "sha256-pTN8mJxbXvnhL11PCH/ZLeSqW0GV124Y3JnDcLek8JE=";
> +        };
> +        doCheck = false;
> +      });
> +      mautrix = super.mautrix.overridePythonAttrs (oldAttrs: rec {
> +        version = "0.2.0";

Sorry, fixed!
