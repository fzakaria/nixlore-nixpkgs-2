From: "lbonn" <lbonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/hostapd: Disable insecure TKIP, enable 802.11n/ac, usability
Date: Thu, 19 Nov 2020 19:53:56 +0000
Message-ID: <91188.c730600858@nixpkgs.nixlore.dev>
In-Reply-To: <91188@nixpkgs.nixlore.dev>
References: <91188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91188#issuecomment-730600858
X-GitHub-Login: lbonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse @gloaming To consider if you want to replace `extraConfig` with `settings`, fields such as `ssid` or `bss` can appear multiple times in hostapd.conf: [example](https://wiki.gentoo.org/wiki/Hostapd#802.11b.2Fg.2Fn_triple_AP).

In this case, merging is undesirable, so it could be quite complicated  to transition.
