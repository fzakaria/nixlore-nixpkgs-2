From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [gnome] Pantheon: drop dark style preference patch part 1
Date: Sat, 12 Mar 2022 14:38:05 +0000
Message-ID: <163828.c1065894360@nixpkgs.nixlore.dev>
In-Reply-To: <163828@nixpkgs.nixlore.dev>
References: <163828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163828#issuecomment-1065894360
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah sorry... actually I just built a Pantheon VM on 6c85fd053052d9c3073973d127cf22c7b1a8797f, seems that dark style also no longer works on libadwaita apps (e.g. gnome-clocks and mousai) in Pantheon now... (i.e. it works on current nixos-unstable). Re-logging does not help.

Dark style still works on native Pantheon apps (e.g. switchboard).

Is it possible that some update breaks this? I though the dark mode is cross-desktop and should not break easily :crying_cat_face:
