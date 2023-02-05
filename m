From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/manual/manpages: add description on previewing manpage files
Date: Sun, 05 Feb 2023 23:03:36 +0000
Message-ID: <214833.rc1096825163@nixpkgs.nixlore.dev>
In-Reply-To: <214833.patch.ae88ec750c9c@nixpkgs.nixlore.dev>
References: <214833@nixpkgs.nixlore.dev> <214833.patch.ae88ec750c9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214833#discussion_r1096825163
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/manpages/README.md b/nixos/doc/manual/manpages/README.md
> @@ -4,6 +4,8 @@ This is the collection of NixOS manpages, excluding `configuration.nix(5)`.
>  
>  Man pages are written in [`mdoc(7)` format](https://mandoc.bsd.lv/man/mdoc.7.html) and should be portable between mandoc and groff for rendering (though minor differences may occur, mandoc and groff seem to have slightly different spacing rules.)
>  
> +For previewing edited files, you can just run `man path/to/file.8` and you will see it rendered.

```suggestion
For previewing edited files, you can just run `man -l path/to/file.8` and you will see it rendered.
```
opening a local file is only a fallback if the argument can't be resolved from the system catalog, giving it explicitly avoid pitfalls if folks are already in the same directory as the page. otherwise this looks good, thank you!
