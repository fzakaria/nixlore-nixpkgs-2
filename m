From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile: 2.2.7 -> 3.0.5
Date: Mon, 08 Mar 2021 18:08:21 +0000
Message-ID: <115419.rc589637844@nixpkgs.nixlore.dev>
In-Reply-To: <115419.patch.2abcb3c25d1a@nixpkgs.nixlore.dev>
References: <115419@nixpkgs.nixlore.dev> <115419.patch.2abcb3c25d1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115419#discussion_r589637844
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/guile/default.nix b/pkgs/development/interpreters/guile/default.nix
> @@ -76,43 +89,43 @@
> [...]
> -      support for many SRFIs, packaged for use in a wide variety of
> -      environments.  In addition to implementing the R5RS Scheme standard
> -      and a large subset of R6RS, Guile includes a module system, full access
> -      to POSIX system calls, networking support, multiple threads, dynamic
> -      linking, a foreign function call interface, and powerful string
> -      processing.
> +    + ''
> +      sed -i "$out/lib/pkgconfig/guile"-*.pc    \

I would prefer if this would be converted to substituteInPlace to notice regressions earlier.
