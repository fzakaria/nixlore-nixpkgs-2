From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ligo: init at 0.26
Date: Fri, 15 Oct 2021 14:38:33 +0000
Message-ID: <141471.rc729880304@nixpkgs.nixlore.dev>
In-Reply-To: <141471.rc729309120@nixpkgs.nixlore.dev>
References: <141471@nixpkgs.nixlore.dev> <141471.rc729309120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141471#discussion_r729880304
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ligo/default.nix b/pkgs/development/compilers/ligo/default.nix
> @@ -0,0 +1,62 @@
> +{ lib
> +, fetchFromGitLab
> +, coq
> +, ocamlPackages

How do I set the ocaml version for coq in this scenario?
