From: "ggPeti" <ggPeti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildEnv: better warning and error messages
Date: Mon, 16 Aug 2021 10:16:13 +0000
Message-ID: <134215.rc689410778@nixpkgs.nixlore.dev>
In-Reply-To: <134215.rc689407160@nixpkgs.nixlore.dev>
References: <134215@nixpkgs.nixlore.dev> <134215.rc689407160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134215#discussion_r689410778
X-GitHub-Login: ggPeti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
> @@ -55,4 +55,6 @@ with pkgs;
>    trivial-overriding = callPackage ../build-support/trivial-builders/test-overriding.nix {};
>  
>    writers = callPackage ../build-support/writers/test.nix {};
> +
> +  buildEnv = callPackage ../build-support/buildenv/test.nix {};

Sorted it, while keeping cc related stuff at the top and keeping stuff that had no empty lines between them together.
