From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] Clean up contributing documentation
Date: Mon, 14 Aug 2023 16:35:41 +0000
Message-ID: <245243.rc1293711593@nixpkgs.nixlore.dev>
In-Reply-To: <245243.rc1293290835@nixpkgs.nixlore.dev>
References: <245243@nixpkgs.nixlore.dev> <245243.rc1293290835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245243#discussion_r1293711593
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/coding-conventions.chapter.md b/doc/contributing/coding-conventions.chapter.md
> @@ -1,693 +1,63 @@
> [...]
> -  not
> -
> -  ```nix
> -  { arg1, arg2 }:
> -    assert system == "i686-linux";
> -      stdenv.mkDerivation { ...
> -  ```
> +This section has been moved to [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

We can't use relative links because this is the rendered manual to be shown on `nixos.org` where the source isn't available.
