From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome.gnome-shell: 40.3 -> 40.4
Date: Sat, 21 Aug 2021 12:17:28 +0000
Message-ID: <134960.c903108183@nixpkgs.nixlore.dev>
In-Reply-To: <134960@nixpkgs.nixlore.dev>
References: <134960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134960#issuecomment-903108183
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your contribution, welcome!

> I couldn't build it at the time due to limited disk space, but I can confirm that it builds and runs on my machine. `gnome-shell --version` outputs `40.4`, but opening GNOME Settings -> About outputs GNOME Version as 40.3. Not sure entirely what's happening here.

I think `gnome-desktop` provides this:

https://github.com/NixOS/nixpkgs/blob/8a0238e5a009283e78f82c1cc2561294bef8a647/pkgs/desktops/gnome/core/gnome-control-center/paths.patch#L65-L69

https://github.com/NixOS/nixpkgs/blob/8a0238e5a009283e78f82c1cc2561294bef8a647/pkgs/desktops/gnome/core/gnome-control-center/default.nix#L81-L87

Maybe also take at look at [`gnome-version.xml.in`](https://gitlab.gnome.org/GNOME/gnome-desktop/-/blob/2623601b332ebb2b809b6b77d70c8702330409eb/gnome-version.xml.in) and [`meson.build`](https://gitlab.gnome.org/GNOME/gnome-desktop/-/blob/2623601b332ebb2b809b6b77d70c8702330409eb/meson.build#L107-L113) of the `gnome-desktop` repository if you wish.
