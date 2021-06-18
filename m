From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xdg-desktop-portal-wlr: 0.3.0 -> 0.4.0 and module
Date: Fri, 18 Jun 2021 08:38:10 +0000
Message-ID: <127085.rc654250413@nixpkgs.nixlore.dev>
In-Reply-To: <127085.rc654248159@nixpkgs.nixlore.dev>
References: <127085@nixpkgs.nixlore.dev> <127085.rc654248159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127085#discussion_r654250413
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/wayland.xml b/nixos/doc/manual/configuration/wayland.xml
> @@ -20,4 +20,14 @@
>    essential utilities. Now you can start <package>sway</package> from the TTY
>    console.
>   </para>
> +
> + <para>
> +  If you are using a wlroots-based compositor, like sway, and want to be able to
> +  share your screen, you might want to activate this option:

I'm not sure I understand the comment. If this is about the wording "you might want to" instead of "you will want to", it's just that the end user can choose to do `xdg.portal.extraPortal = [ pkgs.xdg-desktop-portal-wlr ]` instead and it will work fine. It just won't have any configuration file.
