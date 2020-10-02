From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] GNOME 3.38
Date: Fri, 02 Oct 2020 20:09:55 +0000
Message-ID: <98316.c702935580@nixpkgs.nixlore.dev>
In-Reply-To: <98316@nixpkgs.nixlore.dev>
References: <98316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98316#issuecomment-702935580
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> gdm is getting better - it now builds with meson with most of the previously `configureFlags` set in `mesonFlags`. I assume it's not usable yet, and I haven't got to the bottom of the `gnome-session-ctl` and `gnome-settings-daemon` issue, but at least it's a good start.

It's fixed already. The only thing left to do was to get upstream to move this tool out. Currently I've made a project at nix-community https://github.com/nix-community/gnome-session-ctl documenting the issue in the README.md and created a buildsystem just for it. But I should move it to "nice to have" as it doesn't block this PR.
