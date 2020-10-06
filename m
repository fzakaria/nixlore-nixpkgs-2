From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mediatomb: Improve service + add gerbera support and tests
Date: Tue, 06 Oct 2020 08:35:58 +0000
Message-ID: <93450.rc500101217@nixpkgs.nixlore.dev>
In-Reply-To: <93450.patch.a007e07abb46@nixpkgs.nixlore.dev>
References: <93450@nixpkgs.nixlore.dev> <93450.patch.a007e07abb46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93450#discussion_r500101217
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
> @@ -195,7 +195,30 @@ GRANT ALL PRIVILEGES ON *.* TO 'mysql'@'localhost' WITH GRANT OPTION;
>        The NixOS module system now supports freeform modules as a mix between <literal>types.attrsOf</literal> and <literal>types.submodule</literal>. These allow you to explicitly declare a subset of options while still permitting definitions without an associated option. See <xref linkend='sec-freeform-modules'/> for how to use them.
>       </para>
>     </listitem>
> -  </itemizedlist>
> +   <listitem>
> +     <para>
> +       The <link linked="opt-services.mediatomb">mediatomb service</link>
> +       declares new and adapt some options so the configuration generation is

```suggestion
       declares some new and adapts some of the old options so the configuration generation is
```

Grammar seemed off, but I might be wrong (I'm not a native speaker myself).
