From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: add function argument order convention
Date: Wed, 20 Jan 2021 08:49:08 +0000
Message-ID: <110060.rc560778511@nixpkgs.nixlore.dev>
In-Reply-To: <110060.rc560733506@nixpkgs.nixlore.dev>
References: <110060@nixpkgs.nixlore.dev> <110060.rc560733506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110060#discussion_r560778511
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

Sorting alphabetically is easier to automate and in the end it does not matter which way we do it.
