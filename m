From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Alternative lisp modules
Date: Fri, 29 Apr 2022 11:45:58 +0000
Message-ID: <170149.rc861727604@nixpkgs.nixlore.dev>
In-Reply-To: <170149.patch.7ac6f7279d7a@nixpkgs.nixlore.dev>
References: <170149@nixpkgs.nixlore.dev> <170149.patch.7ac6f7279d7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170149#discussion_r861727604
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lisp-modules-new/doc/nix-cl.md b/pkgs/development/lisp-modules-new/doc/nix-cl.md
> @@ -0,0 +1,98 @@
> +## Use cases
> +
> +This page lists some possible use cases for nix-cl.
> +
> +## Pinning down the exact commits of libraries
> +
> +Sometimes, a bug is fixed upstream but is not yet available in package
> +repositories such as Quicklisp or Ultralisp. The users have to wait

I would probably say «a fix is available» if you want to mention Ultralisp — «fixed upstream» sounds like putting the fix into the main branch of the repo, and Ultralisp usually picks up things literally in a few minutes…
