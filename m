From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Pantheon 6.0.2
Date: Sun, 18 Jul 2021 13:19:23 +0000
Message-ID: <130380.c882055543@nixpkgs.nixlore.dev>
In-Reply-To: <130380@nixpkgs.nixlore.dev>
References: <130380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130380#issuecomment-882055543
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am pushing a workaround that is to rename the original `pantheon.elementary-settings-daemon` to `gnome.gnome-settings-daemon334` and create another `pantheon.elementary-settings-daemon` package. Things look fine and the problem I mentioned was solved (but I don't know whether it will introduce other bugs or not), please comment here if you have any better ideas to handle this.

Interesting. Are they using both gnome-settings-daemon and elementary-settings-daemon? In that case we will indeed need to package both.

Though, we should probably update from 3.34 to whatever version Pantheon expects, just like we did with Mutter.
