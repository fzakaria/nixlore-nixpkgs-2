From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release-notes: mention cinnamon
Date: Thu, 17 Sep 2020 04:11:42 +0000
Message-ID: <97606.rc489956276@nixpkgs.nixlore.dev>
In-Reply-To: <97606.patch.bc3d459cebb5@nixpkgs.nixlore.dev>
References: <97606@nixpkgs.nixlore.dev> <97606.patch.bc3d459cebb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97606#discussion_r489956276
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
> @@ -26,6 +26,12 @@
>     <listitem>
>      <para>GNOME desktop environment was upgraded to 3.36, see its <link xlink:href="https://help.gnome.org/misc/release-notes/3.36/">release notes</link>.</para>
>     </listitem>
> +   <listitem>
> +     <para>
> +     The Cinnamon desktop environment (v4.6) has been added. <varname>services.xserver.desktopManager.cinnamon.enable = true;</varname> to try it out!
> +     Remember that, with any new features it's possible you could run into issues, so please send all support requests to github.com/NixOS/nixpkgs to notify the maintainers.

```suggestion
     Remember that, with any new feature it's possible you could run into issues, so please send all support requests to github.com/NixOS/nixpkgs to notify the maintainers.
```

the link should also be a link in docbook
