From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] docs: expand explanation of patchShebangs hook
Date: Thu, 09 Jun 2022 11:43:06 +0000
Message-ID: <121015.rc893400027@nixpkgs.nixlore.dev>
In-Reply-To: <121015.patch.b7b86c4f548d@nixpkgs.nixlore.dev>
References: <121015@nixpkgs.nixlore.dev> <121015.patch.b7b86c4f548d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121015#discussion_r893400027
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -945,7 +945,70 @@ This runs the strip command on installed binaries and libraries. This removes un
> [...]
> +
> +`--build`
> +: Look up commands available at build time
> +
> +`--host`
> +: Look up commands available at run time
> +
> +#### Examples

```suggestion
##### Flags

`--build`
: Look up commands available at build time

`--host`
: Look up commands available at run time

##### Examples
```
