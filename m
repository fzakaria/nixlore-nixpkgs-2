From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Haunt update
Date: Fri, 06 Aug 2021 06:38:00 +0000
Message-ID: <132856.rc683984452@nixpkgs.nixlore.dev>
In-Reply-To: <132856.patch.9571253f58df@nixpkgs.nixlore.dev>
References: <132856@nixpkgs.nixlore.dev> <132856.patch.9571253f58df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132856#discussion_r683984452
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/guile/3.0.nix b/pkgs/development/interpreters/guile/3.0.nix
> @@ -0,0 +1,129 @@
> [...]
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/guile-snarf --prefix PATH : "${gawk}/bin"
> +  ''
> +    # XXX: See http://thread.gmane.org/gmane.comp.lib.gnulib.bugs/18903 for
> +    # why `--with-libunistring-prefix' and similar options coming from
> +    # `AC_LIB_LINKFLAGS_BODY' don't work on NixOS/x86_64.
> +  + ''

```suggestion
    # XXX: See http://thread.gmane.org/gmane.comp.lib.gnulib.bugs/18903 for
    # why `--with-libunistring-prefix' and similar options coming from
    # `AC_LIB_LINKFLAGS_BODY' don't work on NixOS/x86_64.
```
