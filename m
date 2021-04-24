From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: add instructions for creating package tests
Date: Sat, 24 Apr 2021 19:16:39 +0000
Message-ID: <120534.rc619697926@nixpkgs.nixlore.dev>
In-Reply-To: <120534.rc619682171@nixpkgs.nixlore.dev>
References: <120534@nixpkgs.nixlore.dev> <120534.rc619682171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120534#discussion_r619697926
X-GitHub-Login: Ma27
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

> Maybe we could also add some info that ofborg and nixpkgs-update will run tests defined this way.

Not sure if I'm misunderstanding you, but isn't that the case for `passthru.tests` already?
