From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/avahi: revert closing firewall port by default
Date: Sat, 10 Dec 2022 21:36:26 +0000
Message-ID: <205399.c1345389305@nixpkgs.nixlore.dev>
In-Reply-To: <205399@nixpkgs.nixlore.dev>
References: <205399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205399#issuecomment-1345389305
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it enabled silently by `services.xserver.desktopManager.gnome.enable`? if so, that's indeed a problem for people because they can't know what they have to do...
