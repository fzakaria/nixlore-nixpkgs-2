From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd 254: systemd-vconsole-setup fails in stage 1
Date: Wed, 28 Feb 2024 12:38:23 +0000
Message-ID: <257904.c1968898132@nixpkgs.nixlore.dev>
In-Reply-To: <257904@nixpkgs.nixlore.dev>
References: <257904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257904#issuecomment-1968898132
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar any proper solution for this? It still affects me, while the font is right there in `/etc/kbd`. Should we have this earlier in boot, I mean, add this path to `boot.initrd.systemd.contents."/etc/kbd"`?
