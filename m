From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/install-tools: Add manpages to packages instead of seperating them
Date: Mon, 14 Aug 2023 22:01:56 +0000
Message-ID: <248701.rc1294010185@nixpkgs.nixlore.dev>
In-Reply-To: <248701.patch.307da96e176c@nixpkgs.nixlore.dev>
References: <248701@nixpkgs.nixlore.dev> <248701.patch.307da96e176c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248701#discussion_r1294010185
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/contributing-to-this-manual.chapter.md b/nixos/doc/manual/contributing-to-this-manual.chapter.md
> @@ -6,31 +6,104 @@ You can quickly check your edits with the following:
> [...]
> +Being written in `mdoc`, these manpages use semantic markup. This file provides a guideline on where to apply which of the semantic elements of `mdoc`.
> +
> +### Command lines and arguments {#ssec-contributing-nixos-tools-cli-and-args}
> +
> +In any manpage, commands, flags and arguments to the *current* executable should be marked according to their semantics. Commands, flags and arguments passed to *other* executables should not be marked like this and should instead be considered as code examples and marked with `Ql`.
> +
> +- Use `Fl` to mark flag arguments, `Ar` for their arguments.
> +- Repeating arguments should be marked by adding ellipses (`...`).

```suggestion
- Repeating arguments should be marked by adding an ellipsis (spelled with periods, `...`).
```
