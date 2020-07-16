From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Bloop: 1.3.4 -> 1.4.3
Date: Thu, 16 Jul 2020 23:50:42 +0000
Message-ID: <91758.rc456140528@nixpkgs.nixlore.dev>
In-Reply-To: <91758.patch.a6715ae510b3@nixpkgs.nixlore.dev>
References: <91758@nixpkgs.nixlore.dev> <91758.patch.a6715ae510b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91758#discussion_r456140528
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bloop/default.nix b/pkgs/development/tools/build-managers/bloop/default.nix
> @@ -1,78 +1,92 @@
> [...]
> -      sha256 = "0lrj25m0nvphz2i5mqjwccpyrd7gn8a5k22k5khrpdh6ldxqis8a";
> -    };
> -
> -    phases = [ "installPhase" ];
> +{ stdenv
> +, fetchurl
> +, coursier
> +, autoPatchelfHook

```suggestion
, autoPatchelfHook
, installShellFiles
, openjdk
```
