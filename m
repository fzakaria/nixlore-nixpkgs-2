From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon Desktop Environment: Gala crashes when logging in when using a device with a touchscreen
Date: Tue, 06 Oct 2020 06:29:56 +0000
Message-ID: <99674.c704060308@nixpkgs.nixlore.dev>
In-Reply-To: <99674@nixpkgs.nixlore.dev>
References: <99674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99674#issuecomment-704060308
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, if I backport this PR to g-s-d for pantheon https://gitlab.gnome.org/GNOME/gnome-settings-daemon/-/merge_requests/37 I think everything should work (since we already backported the stuff for mutter, just not g-s-d)
