From: "bradb423" <bradb423@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox gets 'stuck' while starting for the first time
Date: Mon, 20 Mar 2023 11:47:51 +0000
Message-ID: <221452.c1476081090@nixpkgs.nixlore.dev>
In-Reply-To: <221452@nixpkgs.nixlore.dev>
References: <221452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221452#issuecomment-1476081090
X-GitHub-Login: bradb423
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm pretty certain I've had this issue before, both on GNOME with Wayland.

Have you tried using the environment variables: `MOZ_ENABLE_WAYLAND=1` and `XDG_CURRENT_DESKTOP=sway` ?

You can find more about them here: https://nixos.wiki/wiki/Firefox (Scroll to the bottom of the section labelled `Wayland`)
