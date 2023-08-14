From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/install-tools: Add manpages to packages instead of seperating them
Date: Mon, 14 Aug 2023 22:04:30 +0000
Message-ID: <248701.rc1294011639@nixpkgs.nixlore.dev>
In-Reply-To: <248701.patch.307da96e176c@nixpkgs.nixlore.dev>
References: <248701@nixpkgs.nixlore.dev> <248701.patch.307da96e176c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248701#discussion_r1294011639
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/contributing-to-this-manual.chapter.md b/nixos/doc/manual/contributing-to-this-manual.chapter.md
> @@ -6,31 +6,104 @@ You can quickly check your edits with the following:
> [...]
> +- Use `Fl` to mark flag arguments, `Ar` for their arguments.
> +- Repeating arguments should be marked by adding ellipses (`...`).
> +- Use `Cm` to mark literal string arguments, e.g. the `boot` command argument passed to `nixos-rebuild`.
> +- Optional flags or arguments should be marked with `Op`. This includes optional repeating arguments.
> +- Required flags or arguments should not be marked.
> +- Mutually exclusive groups of arguments should be enclosed in curly brackets, preferably created with `Bro`/`Brc` blocks.
> +
> +When an argument is used in an example it should be marked up with `Ar` again to differentiate it from a constant. For example, a command with a `--host name` flag that calls ssh to retrieve the host's local time would signify this thusly:

```suggestion
When an argument is used in an example it should be marked up with `Ar` again to differentiate it from a constant. For example, a command with a `--host name` option that calls ssh to retrieve the host's local time would signify this thusly:
```

Flag *may* be defined to convey a boolean, often missing vs present, whereas options are freeform; certainly around Nix.
