From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lambda-lisp: init at 2022-08-18
Date: Tue, 17 Oct 2023 05:16:28 +0000
Message-ID: <242101.rc1361519232@nixpkgs.nixlore.dev>
In-Reply-To: <242101.patch.52bdc84582b4@nixpkgs.nixlore.dev>
References: <242101@nixpkgs.nixlore.dev> <242101.patch.52bdc84582b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242101#discussion_r1361519232
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lambda-lisp/default.nix b/pkgs/development/interpreters/lambda-lisp/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +, fetchFromGitHub
> +, fetchurl
> +, runtimeShell
> +}:
> +
> +let
> +  stdenv = gccStdenv;
> +  s = import ./sources.nix { inherit fetchurl fetchFromGitHub; };

https://github.com/Mic92/nix-update/pull/202 would make updating the `fetchFromGitHub` sources faster to update
