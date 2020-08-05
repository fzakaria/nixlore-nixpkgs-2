From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/postgresql: fix several issues
Date: Wed, 05 Aug 2020 21:23:23 +0000
Message-ID: <94454.rc466012279@nixpkgs.nixlore.dev>
In-Reply-To: <94454.patch.4f5fc729c733@nixpkgs.nixlore.dev>
References: <94454@nixpkgs.nixlore.dev> <94454.patch.4f5fc729c733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94454#discussion_r466012279
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
> @@ -615,6 +615,17 @@ services.dokuwiki."mywiki" = {
> [...]
>  };
> +</programlisting>
> +    </para>
> +   </listitem>
> +   <listitem>
> +    <para>
> +      The <xref linkend="opt-services.postgresql.dataDir"/> option is now set to <literal>"/var/lib/postgresql/${cfg.package.psqlSchema}"</literal> regardless of your
> +      <literal>stateVersion</literal>. Users with an existing postgresql install that have a <literal>stateVersion</literal> of <literal>17.09</literal> or below

nitpick, but what about
```
<xref linkend="opt-system.stateVersion"/>
```
