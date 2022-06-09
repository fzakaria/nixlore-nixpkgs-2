From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] docs: expand explanation of patchShebangs hook
Date: Thu, 09 Jun 2022 11:40:48 +0000
Message-ID: <121015.rc893398121@nixpkgs.nixlore.dev>
In-Reply-To: <121015.rc892298865@nixpkgs.nixlore.dev>
References: <121015@nixpkgs.nixlore.dev> <121015.rc892298865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121015#discussion_r893398121
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -945,7 +945,70 @@ This runs the strip command on installed binaries and libraries. This removes un
> [...]
> +
> +`#!/usr/bin/env` gets special treatment: `#!/usr/bin/env python` is rewritten to `/nix/store/<hash>/bin/python`.
> +
> +Interpreter paths that point to a valid Nix store location are not changed.
> +
> +::: note
> +A script file must be marked as executable, otherwise it will not be
> +considered. [Trivial Builders](#chap-trivial-builders) do this automatically where appropriate.

What do you suggest as a change?

I can't follow what you mean by calling the fixup hook manually, using the implicit shebang (what is an *implicit* shebang), or typing it (typing what? in what sense?) explicitly.
