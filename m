From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/manual/stdenv: improve cmake documentation
Date: Thu, 12 Nov 2020 00:26:58 +0000
Message-ID: <103506.rc521730673@nixpkgs.nixlore.dev>
In-Reply-To: <103506.rc521696464@nixpkgs.nixlore.dev>
References: <103506@nixpkgs.nixlore.dev> <103506.rc521696464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103506#discussion_r521730673
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.xml b/doc/stdenv/stdenv.xml
> @@ -2111,16 +2111,106 @@ postInstall = ''
>        </para>
>       </listitem>
>      </varlistentry>
> +
>      <varlistentry>
>       <term>
> -      cmake
> +      <anchor xml:id="cmake"/>

What do you mean by using a section?

You can make any element linkable by adding `xlink:href="#targetid` attribute, or if you want to linkify arbitrary text, wrap it with `<link>` element and add the `xlink:href` argument to that. Or if you want to automatically generate the link title, use `<xref linkend="targetid" />` – that should work for chapter, sections, tables, terms…
