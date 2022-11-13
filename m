From: "jordilin" <jordilin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] More GNOME updates (staging)
Date: Sun, 13 Nov 2022 19:41:01 +0000
Message-ID: <197754.c1312805358@nixpkgs.nixlore.dev>
In-Reply-To: <197754@nixpkgs.nixlore.dev>
References: <197754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197754#issuecomment-1312805358
X-GitHub-Login: jordilin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently glib-2.74.1 is causing Gnome keyring to get 100% cpu non-stop using the last update of NixOS unstable - Looking around I've seen this has also been reported in https://gitlab.gnome.org/GNOME/gnome-keyring/-/issues/123 and https://bugs.gentoo.org/878351
