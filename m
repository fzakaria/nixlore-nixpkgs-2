From: "tcbravo" <tcbravo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nvidia: fix egl-wayland loading
Date: Fri, 01 Oct 2021 19:35:31 +0000
Message-ID: <139354.c932499767@nixpkgs.nixlore.dev>
In-Reply-To: <139354@nixpkgs.nixlore.dev>
References: <139354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139354#issuecomment-932499767
X-GitHub-Login: tcbravo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested this PR on a system with a GTX 970. Steam worked without issues in GNOME on Wayland, and I was also able to start a sway session with the overlay mentioned in the Discourse thread.

Most other GL programs ([alacritty](https://github.com/alacritty/alacritty/issues/3904), [mpv](https://github.com/mpv-player/mpv/pull/8646), [PCSX2](https://github.com/PCSX2/pcsx2/issues/1629)) I tried did not work either in GNOME or sway, but I gather that is to be expected (although it's worth noting that #138180 might fix alacritty). That being said, this still seems like a clear improvement to me.
