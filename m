From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal-gtk: remove gnome-settings-daemon
Date: Wed, 03 May 2023 16:45:24 +0000
Message-ID: <229600.c1533367894@nixpkgs.nixlore.dev>
In-Reply-To: <229600@nixpkgs.nixlore.dev>
References: <229600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229600#issuecomment-1533367894
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like the Settings portal is already disabled with the existing package parameter. I've updated this PR to keep `gnome.gnome-settings-daemon` whenever `buildPortalsInGnome` is true.

This feels maybe like what was originally intended?
