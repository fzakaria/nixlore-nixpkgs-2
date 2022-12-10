From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Sat, 10 Dec 2022 01:04:52 +0000
Message-ID: <205190.rc1044938139@nixpkgs.nixlore.dev>
In-Reply-To: <205190.r1211379176@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.r1211379176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1044938139
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path-design.md b/lib/path-design.md
> @@ -0,0 +1,188 @@
> [...]
> +
> +The purpose of this library is to process paths. It does not read files from the filesystem.
> +It exists to support the native Nix path value type with extra functionality.
> +
> +Since the path value type implicitly imports paths from the "eval-time system" into the store,
> +this library explicitly doesn't support build-time or run-time paths, including paths to derivations.
> +
> +Overall, this library works with two basic forms of paths:

Are there non-basic forms of paths?
```suggestion
Overall, this library works with two types of paths:
```
