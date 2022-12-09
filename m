From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Fri, 09 Dec 2022 10:01:33 +0000
Message-ID: <205190.rc1044282757@nixpkgs.nixlore.dev>
In-Reply-To: <205190.r1211379176@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.r1211379176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1044282757
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path-design.md b/lib/path-design.md
> @@ -0,0 +1,177 @@
> +# Path library design
> +
> +This document documents why the `lib.path` library is designed the way it is.
> +
> +The purpose of this library is to process paths. It does not read files from the filesystem.
> +It exists to support the native Nix path value type with extra functionality.

```suggestion
It exists to support the native Nix [path value type] with extra functionality.

[path value type]: https://nixos.org/manual/nix/stable/language/values.html#type-path
```
