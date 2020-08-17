From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.librosa: fix required package pooch
Date: Mon, 17 Aug 2020 22:40:58 +0000
Message-ID: <95605.rc471813527@nixpkgs.nixlore.dev>
In-Reply-To: <95605.rc471607143@nixpkgs.nixlore.dev>
References: <95605@nixpkgs.nixlore.dev> <95605.rc471607143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95605#discussion_r471813527
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pooch/default.nix b/pkgs/development/python-modules/pooch/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +      and not decompress \
> +      and not decompress_fails \
> +      and not extractprocessor_fails \
> +      and not processors \
> +      and not processors \
> +      and not processor_multiplefiles \
> +      and not processor_multiplefiles \
> +      and not integration"

sorry, take a look at https://github.com/NixOS/nixpkgs/blob/233dc9c7d1893efb04c974e5d91f3b4a04fad4fe/doc/languages-frameworks/python.section.md#using-pytestcheckhook

but it also needs to be added to the top of the expression as if it was another package
