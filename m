From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Qt: Do not require mkDerivation
Date: Sun, 10 Jan 2021 23:43:00 +0000
Message-ID: <108888.rc554641392@nixpkgs.nixlore.dev>
In-Reply-To: <108888.patch.5590e365e477@nixpkgs.nixlore.dev>
References: <108888@nixpkgs.nixlore.dev> <108888.patch.5590e365e477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108888#discussion_r554641392
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/qt.section.md b/doc/languages-frameworks/qt.section.md
> @@ -1,102 +1,98 @@
> [...]
>    dontWrapQtApps = true;
>    preFixup = ''
>        wrapQtApp "$out/bin/myapp" --prefix PATH : /path/to/bin
>    '';
>  }
>  ```
> -> Note: `wrapQtAppsHook` ignores files that are non-ELF executables. This means that scripts won't be automatically wrapped so you'll need to manually wrap them as previously mentioned. An example of when you'd always need to do this is with Python applications that use PyQT.
> +> Note: `wrapQtAppsHook` ignores files that are non-ELF executables.

It is now possible to use the following syntax for admonitions.

```
::: note
`wrapQtAppsHook` ignores files that are non-ELF executables.
:::
```
