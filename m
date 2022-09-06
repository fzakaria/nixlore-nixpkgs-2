From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eask: init at 0.6.43
Date: Tue, 06 Sep 2022 09:08:44 +0000
Message-ID: <189789.rc963457897@nixpkgs.nixlore.dev>
In-Reply-To: <189789.rc963142594@nixpkgs.nixlore.dev>
References: <189789@nixpkgs.nixlore.dev> <189789.rc963142594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189789#discussion_r963457897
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

No, what I am saying is that you should give a proper reference for the package, e.g. `eask` instead of `@emacs-eask/eask`.

Also, set the `pname` attribute of the package to `eask` (or if `pname` attribute doesn't exist in `nodePackages` for some reason, set `name` to `eask-${version}` instead).
