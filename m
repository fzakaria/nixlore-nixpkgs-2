From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: cleanup Adobe Flash Player
Date: Sun, 07 Feb 2021 23:17:02 +0000
Message-ID: <112335.rc571716714@nixpkgs.nixlore.dev>
In-Reply-To: <112335.patch.77a76e2ff82e@nixpkgs.nixlore.dev>
References: <112335@nixpkgs.nixlore.dev> <112335.patch.77a76e2ff82e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112335#discussion_r571716714
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2103.xml b/nixos/doc/manual/release-notes/rl-2103.xml
> @@ -466,6 +466,21 @@ self: super:
> [...]
> +    <para>
> +     Adobe Flash Player support has been dropped from the tree. In particular,
> +     the following packages no longer support it:
> +     <itemizedlist>
> +      <listitem><package>chromium</package></listitem>
> +      <listitem><package>firefox</package></listitem>
> +      <listitem><package>qt48</package></listitem>
> +      <listitem><package>qt5.qtwebkit</package></listitem>

[List items](https://tdg.docbook.org/tdg/5.1/listitem.html) need to contain a paragraph of sorts.
```suggestion
      <listitem><simpara><package>chromium</package></simpara></listitem>
      <listitem><simpara><package>firefox</package></simpara></listitem>
      <listitem><simpara><package>qt48</package></simpara></listitem>
      <listitem><simpara><package>qt5.qtwebkit</package></simpara></listitem>
```
