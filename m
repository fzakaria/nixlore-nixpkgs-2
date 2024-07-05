From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fcitx5 doesn't work on GNOME Wayland
Date: Fri, 05 Jul 2024 15:43:49 +0000
Message-ID: <129442.c2211090827@nixpkgs.nixlore.dev>
In-Reply-To: <129442@nixpkgs.nixlore.dev>
References: <129442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129442#issuecomment-2211090827
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW with the plasma6 module you don't need to set any environment variables for Fcitx5 to work. In fact it will yell at you if you do.

HOWEVER if you are switching over from an older version or from X11 you should make sure to delete all KDE and Fcitx-related files and subdirectories from your `~/.config` as those probably still try to launch the X11 version of Fcitx5
