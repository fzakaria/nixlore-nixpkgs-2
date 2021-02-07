From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: cleanup Adobe Flash Player
Date: Sun, 07 Feb 2021 23:19:09 +0000
Message-ID: <112335.rc571717037@nixpkgs.nixlore.dev>
In-Reply-To: <112335.rc571716714@nixpkgs.nixlore.dev>
References: <112335@nixpkgs.nixlore.dev> <112335.rc571716714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112335#discussion_r571717037
X-GitHub-Login: lovesegfault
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

Fixed!
