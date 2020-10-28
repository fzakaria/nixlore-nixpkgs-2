From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos.manual: introduce Wayland section
Date: Wed, 28 Oct 2020 18:45:15 +0000
Message-ID: <98938.rc513681526@nixpkgs.nixlore.dev>
In-Reply-To: <98938.patch.c9b669a2839b@nixpkgs.nixlore.dev>
References: <98938@nixpkgs.nixlore.dev> <98938.patch.c9b669a2839b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98938#discussion_r513681526
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/wayland.xml b/nixos/doc/manual/configuration/wayland.xml
> @@ -0,0 +1,23 @@
> [...]
> +  embeds the Wayland 'Server' functionality. This means it is sufficient to
> +  install a Wayland Compositor such as <command>sway</command> without
> +  separately enabling a Wayland server:
> +<programlisting>
> +<xref linkend="opt-programs.sway.enable"/> = true;
> +</programlisting>
> +  This installs the <command>sway</command> compositor along with some
> +  essential utilities. Now you can start <command>sway</command> from the TTY

```suggestion
  essential utilities. Now you can start <package>sway</package> from the TTY
```
