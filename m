From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fontconfig: Fix compatibility with unstable apps
Date: Tue, 08 Sep 2020 11:38:07 +0000
Message-ID: <97441.c688810852@nixpkgs.nixlore.dev>
In-Reply-To: <97441@nixpkgs.nixlore.dev>
References: <97441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97441#issuecomment-688810852
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirmed in 20.03 VM with this patch, that running piper from unstable no longer creates the cache in user's profile. (And running it with `FONTCONFIG_FILE=/etc/fonts/2.10/fonts.conf` still does.)
