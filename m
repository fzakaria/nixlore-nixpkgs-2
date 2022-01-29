From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vte: 0.64.2 -> 0.66.2
Date: Sat, 29 Jan 2022 07:00:00 +0000
Message-ID: <157223.c1024852167@nixpkgs.nixlore.dev>
In-Reply-To: <157223@nixpkgs.nixlore.dev>
References: <157223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157223#issuecomment-1024852167
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/142731#commitcomment-58711525
https://gitlab.gnome.org/GNOME/vte/-/blob/0.66.2/meson.build#L33

I guess `meson.build:144:0: ERROR: Assert failed: option -std=gnu++20 not supported by gcc` will still happen on aarch64-linux as aarch64-linux is still on gcc9, let's see what ofborg will say about this.
