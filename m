From: "alejandrosame" <alejandrosame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] nixpkgs manual: doc python: reference api coverage
Date: Tue, 22 Aug 2023 16:17:47 +0000
Message-ID: <250780.rc1301888447@nixpkgs.nixlore.dev>
In-Reply-To: <250780.patch.96531ee1d5f4@nixpkgs.nixlore.dev>
References: <250780@nixpkgs.nixlore.dev> <250780.patch.96531ee1d5f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250780#discussion_r1301888447
X-GitHub-Login: alejandrosame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -20,6 +20,347 @@ ps
> [...]
> +
> +`TODO`
> +
> +#### pkgs.${python} {#python-pkgs-xpythonx}
> +
> +`TODO`
> +
> +#### pkgs.${python}.buildEnv {#python-pkgs-xpythonx-buildEnv}

@pennae Any ideas on how to represent something like `${var}` in the reference part? While this is WIP, I'm using `xvarx` just to have make it work, but it's not ideal. Going for especial characters makes the `nrd` break, and anyway it might be a good idea to not be too fancy with the character set in the links.
