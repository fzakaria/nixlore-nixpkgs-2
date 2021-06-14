From: "sydneymeyer" <sydneymeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xrdp configuration cannot easily get access to xsession start scripts
Date: Mon, 14 Jun 2021 01:42:02 +0000
Message-ID: <126265.c860313962@nixpkgs.nixlore.dev>
In-Reply-To: <126265@nixpkgs.nixlore.dev>
References: <126265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126265#issuecomment-860313962
X-GitHub-Login: sydneymeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had similar errors in my logs and issues with gtk-apps after the upgrade to 21.05, although i use sway instead of gnome.

I do not fully understand what has happened here, but after much fiddling around, manually starting a dbus user session with `dbus-daemon --session --address=unix:path=$XDG_RUNTIME_DIR/bus` appears to have things started working again.
