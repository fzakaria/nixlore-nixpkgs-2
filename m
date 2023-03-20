From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox gets 'stuck' while starting for the first time
Date: Mon, 20 Mar 2023 12:00:35 +0000
Message-ID: <221452.c1476097262@nixpkgs.nixlore.dev>
In-Reply-To: <221452@nixpkgs.nixlore.dev>
References: <221452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221452#issuecomment-1476097262
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm pretty certain I've had this issue before, both on GNOME with Wayland.

Thanks for chiming in!

> Have you tried using the environment variables: `MOZ_ENABLE_WAYLAND=1` 

I thought `MOZ_ENABLE_WAYLAND=1` was no longer needed since https://github.com/NixOS/nixpkgs/pull/201359 . I verified with 'xeyes' that indeed Firefox is using Wayland (the eyes don't move when I move the cursor through the Firefox window).

> and `XDG_CURRENT_DESKTOP=sway` ?

For clarity, I'm using sway on the machine where firefox works fine, and the default GNOME windowmanager on the machine where it isn't (https://codeberg.org/eicas/desktop-config/src/branch/main/configuration.nix)

> You can find more about them here: https://nixos.wiki/wiki/Firefox (Scroll to the bottom of the section labelled `Wayland`)

It looks like that page could use an update to reflect https://github.com/NixOS/nixpkgs/pull/201359 , but I'll wait until I'm more sure about it ;)
