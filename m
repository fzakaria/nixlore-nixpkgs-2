From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/multiple-output: codify convention co-installable doc outputs
Date: Fri, 03 Jun 2022 21:32:28 +0000
Message-ID: <175650.rc889366268@nixpkgs.nixlore.dev>
In-Reply-To: <175650.rc887366933@nixpkgs.nixlore.dev>
References: <175650@nixpkgs.nixlore.dev> <175650.rc887366933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175650#discussion_r889366268
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/multiple-output.chapter.md b/doc/stdenv/multiple-output.chapter.md
> @@ -101,6 +101,8 @@ is meant for libraries, typically residing in `lib/` and `libexec/`. They go to
>  
>  is for user documentation, typically residing in `share/doc/`. It goes to `doc` or `out` by default.
>  
> +Packages SHOULD build offline html documentation if possible (e.g from Sphinx or TexInfo sources). Packages MAY also build and install documentation in different formats (text, pdf, eput). Documentation outputs of different versions of same application SHOULD be co-installable; installing documentation into `share/doc/$name` (not `share/doc/$pname`) is easy way to achieve it.

Done it.
