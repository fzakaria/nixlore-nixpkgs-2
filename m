From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: add instructions for creating package tests
Date: Sat, 24 Apr 2021 18:41:25 +0000
Message-ID: <120534.rc619694253@nixpkgs.nixlore.dev>
In-Reply-To: <120534.rc619682171@nixpkgs.nixlore.dev>
References: <120534@nixpkgs.nixlore.dev> <120534.rc619682171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120534#discussion_r619694253
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/coding-conventions.chapter.md b/doc/contributing/coding-conventions.chapter.md
> @@ -512,3 +512,73 @@ If you do need to do create this sort of patch file, one way to do so is with gi
> [...]
> +    ${phoronix-test-suite}/bin/phoronix-test-suite dummy_module.dummy-command >/dev/null
> +    # needed for Nix to register the command as successful
> +    touch $out
> +  ''
> +```
> +
> +### Running package tests {#ssec-package-tests-running}
> +

yes, but i want to get this merged asap, so people can start writing tests. this was blocked for too long
