From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: make GIO_EXTRA_MODULES a session variable, take two
Date: Sat, 15 Jan 2022 20:11:49 +0000
Message-ID: <151105.c1013747105@nixpkgs.nixlore.dev>
In-Reply-To: <151105@nixpkgs.nixlore.dev>
References: <151105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151105#issuecomment-1013747105
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Less hacky fix following upstream discussion: allow gnome-session to find GDM's `gnome-login.session`.

@ofborg test gnome gnome-xorg

(I've confirmed that this fixes GDM, and it doesn't affect anything else)
