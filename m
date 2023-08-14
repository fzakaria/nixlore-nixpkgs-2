From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] Clean up contributing documentation
Date: Mon, 14 Aug 2023 10:30:15 +0000
Message-ID: <245243.rc1293290835@nixpkgs.nixlore.dev>
In-Reply-To: <245243.patch.1e1cd398d449@nixpkgs.nixlore.dev>
References: <245243@nixpkgs.nixlore.dev> <245243.patch.1e1cd398d449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245243#discussion_r1293290835
X-GitHub-Login: FRidh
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

These types of links, while useful when browsing through a browser, now hardcode the branch. I think you can just use relative links.
