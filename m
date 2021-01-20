From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: add function argument order convention
Date: Wed, 20 Jan 2021 13:11:53 +0000
Message-ID: <110060.rc560948552@nixpkgs.nixlore.dev>
In-Reply-To: <110060.rc560733506@nixpkgs.nixlore.dev>
References: <110060@nixpkgs.nixlore.dev> <110060.rc560733506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110060#discussion_r560948552
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/coding-conventions.xml b/doc/contributing/coding-conventions.xml
> @@ -178,6 +178,12 @@ args.stdenv.mkDerivation (args // {
>  </programlisting>
>      </para>
>     </listitem>
> +   <listitem>
> +    <para>
> +     Arguments should be listed in the order they are used, with the

> Do you not use grep/your editor's search functionality?

Why should I use search if I can just scroll up and instantly find something? 
Searching for me is only useful in very big files which I can't overlook in two pages.

And no, alphabetically sorting is not one command away. If I change inputs and first need to sort them than they will stay this way. Having a pre commit hook is also not an option for me because they caused me more trouble than good.

In my opinion this first requires sorting nix files otherwise it won't work.
