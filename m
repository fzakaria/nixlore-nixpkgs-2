From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] doc/stdenv: Move non-stdenv hooks out of stdenv chapter
Date: Thu, 13 Oct 2022 13:47:37 +0000
Message-ID: <195796.rc994669749@nixpkgs.nixlore.dev>
In-Reply-To: <195796.patch.2db8de920eeb@nixpkgs.nixlore.dev>
References: <195796@nixpkgs.nixlore.dev> <195796.patch.2db8de920eeb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195796#discussion_r994669749
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/automake.section.md b/doc/hooks/automake.section.md
> @@ -0,0 +1,4 @@
> +
> +### Automake {#setup-hook-automake}
> +
> +Adds the `share/aclocal` subdirectory of each build input to the `ACLOCAL_PATH` environment variable.

Short files like this one are necessary for doc tooling reasons.

Instead of worrying about short files, we should be adding examples, explanations, etc, or move the content to other chapters and perhaps index them. That's for later though.
