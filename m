From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos.manual: introduce Wayland section
Date: Wed, 28 Oct 2020 18:44:42 +0000
Message-ID: <98938.rc513681179@nixpkgs.nixlore.dev>
In-Reply-To: <98938.patch.c9b669a2839b@nixpkgs.nixlore.dev>
References: <98938@nixpkgs.nixlore.dev> <98938.patch.c9b669a2839b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98938#discussion_r513681179
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/wayland.xml b/nixos/doc/manual/configuration/wayland.xml
> @@ -0,0 +1,23 @@
> [...]
> +
> + <para>
> +  While X11 (see <xref linkend="sec-x11"/>) is still the primary display
> +  technology on NixOS, Wayland support is steadily improving.
> +  Where X11 separates the X Server and the window manager, on Wayland those
> +  are combined: a Wayland Compositor is like an X11 window manager, but also
> +  embeds the Wayland 'Server' functionality. This means it is sufficient to
> +  install a Wayland Compositor such as <command>sway</command> without

```suggestion
  install a Wayland Compositor such as <package>sway</package> without
```
