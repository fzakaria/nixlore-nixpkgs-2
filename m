From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] lisp-modules: replace with an implementation based on github:uthar/nix-cl
Date: Thu, 02 Mar 2023 15:31:57 +0000
Message-ID: <218870.rc1123290478@nixpkgs.nixlore.dev>
In-Reply-To: <218870.rc1123197188@nixpkgs.nixlore.dev>
References: <218870@nixpkgs.nixlore.dev> <218870.rc1123197188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218870#discussion_r1123290478
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/lisp.section.md b/doc/languages-frameworks/lisp.section.md
> @@ -0,0 +1,282 @@
> [...]
> +The import process is implemented in the `import` directory as Common Lisp
> +functions in the `org.lispbuilds.nix` ASDF system. To run the script, one can
> +execute `ql-import.lisp`:
> +
> +```
> +$ nix-shell
> +$ sbcl --script ql-import.lisp
> +```

OK 
https://github.com/NixOS/nixpkgs/compare/f7d59f31a8a5a7b34a17772cbbc0447fa73baa73..6f26e173cf901372eb22e88d0c1a786984eb75ad#diff-e863f334ae54fd0ec4369e5fbe4fb69e36a4f1bcc2c69968cc0e57566b2c21e1
