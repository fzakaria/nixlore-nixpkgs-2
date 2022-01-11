From: "vvs-" <vvs-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME Session Crashes with Auto-Login
Date: Tue, 11 Jan 2022 22:18:56 +0000
Message-ID: <103746.c1010408967@nixpkgs.nixlore.dev>
In-Reply-To: <103746@nixpkgs.nixlore.dev>
References: <103746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103746#issuecomment-1010408967
X-GitHub-Login: vvs-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a crash on NixOS 21.11 with autologin and _disabled_ Wayland. This seems to be related: [local-display-factory: Don't crash if Xorg and Wayland are both unavailable](https://gitlab.gnome.org/GNOME/gdm/-/merge_requests/160)
