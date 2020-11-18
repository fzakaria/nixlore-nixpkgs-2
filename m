From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/defaults: init
Date: Wed, 18 Nov 2020 00:22:37 +0000
Message-ID: <101127.rc525613012@nixpkgs.nixlore.dev>
In-Reply-To: <101127.patch.2c5da347472f@nixpkgs.nixlore.dev>
References: <101127@nixpkgs.nixlore.dev> <101127.patch.2c5da347472f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101127#discussion_r525613012
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2103.xml b/nixos/doc/manual/release-notes/rl-2103.xml
> @@ -26,6 +26,22 @@
>     <listitem>
>      <para>GNOME desktop environment was upgraded to 3.38, see its <link xlink:href="https://help.gnome.org/misc/release-notes/3.38/">release notes</link>.</para>
>     </listitem>
> +   <listitem>

In addition to the nixos release notes we should probably mention it in the stdenv docs so new contributors will be able to read up on it. We already document `passthur.updateScript` there so this wouldn't be too weird.
