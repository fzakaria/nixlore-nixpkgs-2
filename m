From: "oceileachair" <oceileachair@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome.gnome-shell: 40.3 -> 40.4
Date: Sat, 21 Aug 2021 11:08:47 +0000
Message-ID: <134960.c903100381@nixpkgs.nixlore.dev>
In-Reply-To: <134960@nixpkgs.nixlore.dev>
References: <134960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134960#issuecomment-903100381
X-GitHub-Login: oceileachair
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I couldn't build it at the time due to limited disk space, but I can confirm that it builds and runs on my machine. `gnome-shell --version` outputs `40.4`, but opening GNOME Settings -> About outputs GNOME Version as 40.3. Not sure entirely what's happening here.

I know that GNOME Settings [reads an XML file](https://gitlab.gnome.org/GNOME/gnome-control-center/-/blob/master/panels/info-overview/cc-info-overview-panel.c#L152) containing the version, but not sure what component of GNOME sets that version.
