From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.eugleo.magic-racket: init at 0.5.7
Date: Mon, 26 Jul 2021 14:56:10 +0000
Message-ID: <131154.rc676683274@nixpkgs.nixlore.dev>
In-Reply-To: <131154.rc676646018@nixpkgs.nixlore.dev>
References: <131154@nixpkgs.nixlore.dev> <131154.rc676646018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131154#discussion_r676683274
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
> @@ -513,6 +513,28 @@ let
> [...]
> +        meta = with lib; {
> +          changelog = "https://marketplace.visualstudio.com/items/evzen-wybitul.magic-racket/changelog";
> +          description = "The best coding experience for Racket in VS Code ";
> +          downloadPage = "https://marketplace.visualstudio.com/items?itemName=evzen-wybitul.magic-racket";
> +          homepage = "https://github.com/Eugleo/magic-raket";
> +          license = licenses.agpl3Only;
> +
> +        };

actually https://github.com/NixOS/nixpkgs/pull/131580
I've added more fixes to it.
There was a broken link. I've made the meta change too
