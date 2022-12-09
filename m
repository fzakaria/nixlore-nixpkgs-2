From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Fri, 09 Dec 2022 11:22:08 +0000
Message-ID: <205190.rc1044354055@nixpkgs.nixlore.dev>
In-Reply-To: <205190.r1211379176@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.r1211379176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1044354055
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path-design.md b/lib/path-design.md
> @@ -0,0 +1,177 @@
> [...]
> +  This also gives you the ability to correctly handle symlinks
> +
> +
> +
> +### Trailing slashes
> +[trailing-slashes]: #trailing-slashes
> +
> +Context: Relative paths can contain trailing slashes, like `foo/`, indicating that the path points to a directory and not a file

```suggestion
Context: Relative paths can contain trailing slashes, like `foo/`, indicating that the path points to a directory and not a file.
```
