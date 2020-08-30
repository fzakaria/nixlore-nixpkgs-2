From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Document conventions around adding new maintainers
Date: Sun, 30 Aug 2020 10:31:22 +0000
Message-ID: <96666.rc479752002@nixpkgs.nixlore.dev>
In-Reply-To: <96666.patch.292de46c5b9c@nixpkgs.nixlore.dev>
References: <96666@nixpkgs.nixlore.dev> <96666.patch.292de46c5b9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96666#discussion_r479752002
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/meta.xml b/doc/stdenv/meta.xml
> @@ -190,7 +190,7 @@ hello-2.3  A program that produces a familiar, friendly greeting
>      <listitem>
>       <para>
>        A list of names and e-mail addresses of the maintainers of this Nix expression. If you would like to be a maintainer of a package, you may want to add yourself to <link
> -    xlink:href="https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix"><filename>nixpkgs/maintainers/maintainer-list.nix</filename></link> and write something like <literal>[ stdenv.lib.maintainers.alice stdenv.lib.maintainers.bob ]</literal>.
> +    xlink:href="https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix"><filename>nixpkgs/maintainers/maintainer-list.nix</filename></link>  (in a separate commit titled 'maintainers: add alice'), and write something like <literal>[ stdenv.lib.maintainers.alice stdenv.lib.maintainers.bob ]</literal>.

Maybe we can also use `with` in the example like most of the packages do these days?
```suggestion
    xlink:href="https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix"><filename>nixpkgs/maintainers/maintainer-list.nix</filename></link>  (in a separate commit titled 'maintainers: add alice'), and write something like <literal>with stdenv.lib.maintainers; [ alice bob ]</literal>.
```
