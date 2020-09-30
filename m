From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GDM start failed, possibly related to wpa_supplicant
Date: Wed, 30 Sep 2020 19:52:49 +0000
Message-ID: <99184.c701609415@nixpkgs.nixlore.dev>
In-Reply-To: <99184@nixpkgs.nixlore.dev>
References: <99184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99184#issuecomment-701609415
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So if you change to iwd, which basically axes wpa_supplicant, it's likely that the problem isn't one with wpa_supplicant but common to both. I think gdm (the display-manager) not starting is really weird. It could be that it seems in the codebase there wasn't a good understanding on properly requiring networking https://www.freedesktop.org/wiki/Software/systemd/NetworkTarget/ (ref https://github.com/NixOS/nixpkgs/issues/60900). Anyways, that's probably another issue we just crossed paths with. 

> sometimes

This makes this issue a lot more difficult. ATM I don't think I have anything else to add as I'm short on bandwidth :frowning: Sorry about that.
