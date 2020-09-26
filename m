From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] GNOME 3.38
Date: Sat, 26 Sep 2020 00:03:43 +0000
Message-ID: <98316.c699229942@nixpkgs.nixlore.dev>
In-Reply-To: <98316@nixpkgs.nixlore.dev>
References: <98316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98316#issuecomment-699229942
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I decided to split out gnome-session-ctl into its own project https://github.com/nix-community/gnome-session-ctl.
It would be nice if upstream could do this too (it's one executable).

Also updated https://gitlab.gnome.org/GNOME/gnome-settings-daemon/-/merge_requests/202 to be a `gnome_session_ctl_path` option as @jtojnar suggested.
