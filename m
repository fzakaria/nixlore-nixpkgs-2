From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] modprobe: install systemd's modprobe options
Date: Sat, 26 Feb 2022 16:21:15 +0000
Message-ID: <161391.c1052268265@nixpkgs.nixlore.dev>
In-Reply-To: <161391@nixpkgs.nixlore.dev>
References: <161391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161391#issuecomment-1052268265
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only change here is that dummy0 isnt autocreated anymore. If that causes you problems you need to create one manually like `ip link add dummy0 type dummy`.

Currently on on my phone so I didn't check our your links.

We probably forgot to announce this as a breaking change, I'm sorry for that. Added to my to-do.
