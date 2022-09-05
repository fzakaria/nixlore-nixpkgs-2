From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eask: init at 0.6.43
Date: Mon, 05 Sep 2022 22:33:45 +0000
Message-ID: <189789.rc963142594@nixpkgs.nixlore.dev>
In-Reply-To: <189789.patch.9961e915b3a5@nixpkgs.nixlore.dev>
References: <189789@nixpkgs.nixlore.dev> <189789.patch.9961e915b3a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189789#discussion_r963142594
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

Ok, this was slightly confusing for me (first time I see this format). It seems that this generates a `nodePackages."@emacs-eask/eask"` instead of `nodePackages.eask` as I expected initially. This is clear a non-standard name, but it can still be referenced.

However I think it would be better to give a proper package name. Taking the example `@bitwarden/cli`: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/node-packages/overrides.nix#L91-L93

I think you should also do something similar for your package.
