From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] afsctool: init at 1.7.0
Date: Mon, 06 Jun 2022 00:10:35 +0000
Message-ID: <176485.rc889755409@nixpkgs.nixlore.dev>
In-Reply-To: <176485.patch.3afa315b1bad@nixpkgs.nixlore.dev>
References: <176485@nixpkgs.nixlore.dev> <176485.patch.3afa315b1bad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176485#discussion_r889755409
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/afsctool/default.nix b/pkgs/tools/filesystems/afsctool/default.nix
> @@ -0,0 +1,32 @@
> +{ lib, stdenv
> +, fetchFromGitHub
> +, pkg-config
> +, cmake
> +, git
> +, zlib
> +, sparsehash
> +, darwin

```suggestion
, CoreServices
```

Use the specific dependency, not the whole Darwin scope.
