From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: add function argument order convention
Date: Wed, 20 Jan 2021 09:36:09 +0000
Message-ID: <110060.rc560815564@nixpkgs.nixlore.dev>
In-Reply-To: <110060.rc560733506@nixpkgs.nixlore.dev>
References: <110060@nixpkgs.nixlore.dev> <110060.rc560733506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110060#discussion_r560815564
X-GitHub-Login: deviant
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

I'm exceedingly curious about your workflow by now, though. Do you not use grep/your editor's search functionality?
