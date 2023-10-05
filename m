From: "corps-fini" <corps-fini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom screen sharing on Gnome wayland
Date: Thu, 05 Oct 2023 15:55:08 +0000
Message-ID: <107233.c1749185727@nixpkgs.nixlore.dev>
In-Reply-To: <107233@nixpkgs.nixlore.dev>
References: <107233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107233#issuecomment-1749185727
X-GitHub-Login: corps-fini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @godelized I believe you are starting zoom in X11 mode by unsetting `XDG_SESSION_TYPE=wayland`.
> 
> It will let you share X11 windows that are being handled by Xwayland but not native wayland ones.

You're most probably right. I think it was the only "fix" I found months ago on this repo issue board to be able to share windows.
Did you test zoom under sway? Did you manage to share X11 windows **and** native ones? I didn't test again since I've set this configuration, I'll give it a try.
