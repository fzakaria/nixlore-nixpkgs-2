From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] [WIP] File set combinators
Date: Wed, 26 Apr 2023 22:15:05 +0000
Message-ID: <222981.rc1178447960@nixpkgs.nixlore.dev>
In-Reply-To: <222981.patch.80e6630e56e3@nixpkgs.nixlore.dev>
References: <222981@nixpkgs.nixlore.dev> <222981.patch.80e6630e56e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222981#discussion_r1178447960
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/functions/fileset.section.md b/doc/functions/fileset.section.md
> @@ -0,0 +1,130 @@
> [...]
> +
> +The most basic way to create file sets is by passing a path to `lib.singleton`. The resulting file set depends on the path:
> +- If the path points to a file, the result is a file set only consisting of that single file
> +- If the path points to a directory, all files in that directory will be in the resulting file set
> +
> +This matches the list of files that would be imported when using string interpolation on the path, e.g. `"${./Makefile}"` or `"${./src}"`.
> +
> +Another way to create file sets is by combining existing file sets together, e.g. using `lib.fileset.unions`:

```suggestion
Another way to create file sets is by combining existing file sets, e.g. with `lib.fileset.unions`:
```
