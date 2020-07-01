From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mullvad-vpn 2020.5 broken
Date: Wed, 01 Jul 2020 10:30:36 +0000
Message-ID: <91923.c652337202@nixpkgs.nixlore.dev>
In-Reply-To: <91923@nixpkgs.nixlore.dev>
References: <91923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91923#issuecomment-652337202
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok adding `networking.iproute2.enable = true;` copies the `iproute2` config files into `/etc`

Mullvad adds `1 mullvad_exclusions` to the end of `/etc/iproute2/rt_tables`

---

IDK if this is an ideal solution or one that fits NixOS but the mullvad daemon is working now.
