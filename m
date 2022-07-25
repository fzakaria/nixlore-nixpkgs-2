From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gcc: enable stripping for cross-compilers
Date: Mon, 25 Jul 2022 09:48:42 +0000
Message-ID: <182513.rc928678721@nixpkgs.nixlore.dev>
In-Reply-To: <182513.patch.0f45ce6e777e@nixpkgs.nixlore.dev>
References: <182513@nixpkgs.nixlore.dev> <182513.patch.0f45ce6e777e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182513#discussion_r928678721
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -739,6 +743,10 @@ Flags passed to the `strip` command applied to the files in the directories list
>  
>  List of directories to search for libraries and executables from which only debugging-related symbols should be stripped. It defaults to `lib lib32 lib64 libexec bin sbin`.
>  
> +##### `stripDebugListTarget` {#var-stdenv-stripDebugListTarget}
> +
> +Like `stripDebugList`, but only applies to packages’ target platform. By default, it’s empty. Useful when supporting cross compilation, but otherwise feel free to ignore.

```suggestion
Like `stripDebugList`, but only applies to packages’ target platform. By default, it’s empty. Useful when supporting cross compilation.
```
