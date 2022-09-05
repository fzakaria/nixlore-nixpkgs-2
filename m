From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eask: init at 0.6.43
Date: Mon, 05 Sep 2022 22:34:53 +0000
Message-ID: <189789.rc963142880@nixpkgs.nixlore.dev>
In-Reply-To: <189789.rc963142594@nixpkgs.nixlore.dev>
References: <189789@nixpkgs.nixlore.dev> <189789.rc963142594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189789#discussion_r963142880
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
> @@ -7,6 +7,7 @@
>  , "@bitwarden/cli"
>  , "@commitlint/cli"
>  , "@commitlint/config-conventional"
> +, "@emacs-eask/eask"

BTW, in this case you probably don't need the override (I think the package name should be correct already). Similar to this: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/node-packages/overrides.nix#L56
