From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] lisp-modules: replace with an implementation based on github:uthar/nix-cl
Date: Thu, 02 Mar 2023 14:35:49 +0000
Message-ID: <218870.rc1123197188@nixpkgs.nixlore.dev>
In-Reply-To: <218870.patch.fdabf61974bb@nixpkgs.nixlore.dev>
References: <218870@nixpkgs.nixlore.dev> <218870.patch.fdabf61974bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218870#discussion_r1123197188
X-GitHub-Login: 7c6f434c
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

If it's non-interactive, a one-liner is more convenient…
