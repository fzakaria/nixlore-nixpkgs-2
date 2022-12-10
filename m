From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Sat, 10 Dec 2022 01:16:09 +0000
Message-ID: <205190.rc1044940102@nixpkgs.nixlore.dev>
In-Reply-To: <205190.r1211379176@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.r1211379176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1044940102
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path-design.md b/lib/path-design.md
> @@ -0,0 +1,188 @@
> [...]
> +Notably we do not make the assumption that we can turn paths into strings using `toString path`.
> +
> +## Design decisions
> +
> +Each subsection here contains a decision along with arguments and counter-arguments for (+) and against (-) that decision.
> +
> +### Leading dots for subpaths
> +[leading-dots]: #leading-dots-for-subpaths

The arguments all apply to relative paths, too.

```suggestion
### Leading dots for relative paths
[leading-dots]: #leading-dots
```
