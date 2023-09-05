From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC 140] Simple package paths, part 1b: Enabling the directory structure
Date: Tue, 05 Sep 2023 13:41:33 +0000
Message-ID: <237439.rc1315918066@nixpkgs.nixlore.dev>
In-Reply-To: <237439.patch.f6467c357419@nixpkgs.nixlore.dev>
References: <237439@nixpkgs.nixlore.dev> <237439.patch.f6467c357419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237439#discussion_r1315918066
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/README.md b/pkgs/by-name/README.md
> @@ -0,0 +1,99 @@
> [...]
> +  lib = pkgs.lib;
> +  stdenv = pkgs.stdenv;
> +  libbar = pkgs.libbar;
> +}
> +```
> +
> +But the package might need `pkgs.libbar_2` instead.
> +While the function be changed to take `libbar_2` directly as an argument,

```suggestion
While the function could be changed to take `libbar_2` directly as an argument,
```
