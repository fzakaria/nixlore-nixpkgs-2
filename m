From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] runInMkShell: init
Date: Sat, 23 Sep 2023 23:53:03 +0000
Message-ID: <256153.rc1335080473@nixpkgs.nixlore.dev>
In-Reply-To: <256153.rc1334903248@nixpkgs.nixlore.dev>
References: <256153@nixpkgs.nixlore.dev> <256153.rc1334903248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256153#discussion_r1335080473
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/special/mkshellwrapper.section.md b/doc/builders/special/mkshellwrapper.section.md
> @@ -0,0 +1,64 @@
> [...]
> +
> +It's basically like the `--run` flag of `nix-shell`, but using Nix expressions.
> +
> +## Usage {#sec-pkgs-mkShellWrapper-usage}
> +
> +```nix
> +{ pkgs ? import <nixpkgs> { } }:
> +pkgs.mkShellWrapper {

Well. I suggested that actually because the name is like `mkShell`. I also added the documentation for it right after `mkShell` because of SEO, discoverability.

I already did this kind of SEO many times like [when I added a section in Hugo docs](https://github.com/gohugoio/hugoDocs/pull/1471) and opened issues while I was troubleshooting stuff and closed them right after with the solution I found so that would get better SEO and reach more people.
