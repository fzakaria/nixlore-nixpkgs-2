From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome: rename from gnome3
Date: Fri, 07 May 2021 21:31:52 +0000
Message-ID: <122107.rc628543639@nixpkgs.nixlore.dev>
In-Reply-To: <122107.patch.cabf8b054974@nixpkgs.nixlore.dev>
References: <122107@nixpkgs.nixlore.dev> <122107.patch.cabf8b054974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122107#discussion_r628543639
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1909.xml b/nixos/doc/manual/release-notes/rl-1909.xml
> @@ -83,10 +83,10 @@
>        like games.
>        <itemizedlist>
>        <para>This can be achieved with the following options which the desktop manager default enables, excluding <literal>games</literal>.</para>
> -      <listitem><para><xref linkend="opt-services.gnome3.core-os-services.enable"/></para></listitem>
> -      <listitem><para><xref linkend="opt-services.gnome3.core-shell.enable"/></para></listitem>
> -      <listitem><para><xref linkend="opt-services.gnome3.core-utilities.enable"/></para></listitem>
> -      <listitem><para><xref linkend="opt-services.gnome3.games.enable"/></para></listitem>
> +      <listitem><para><option>services.gnome3.core-os-services.enable</option></para></listitem>

Had to unref the links since the options have been renamed now but we should preserve the old options in old RNs.
