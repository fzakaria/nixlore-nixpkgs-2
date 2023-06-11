From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hostapd, wpa_supplicant: Enable 802.11ax (Wi-Fi 6) support
Date: Sun, 11 Jun 2023 13:14:58 +0000
Message-ID: <237190.c1586164081@nixpkgs.nixlore.dev>
In-Reply-To: <237190@nixpkgs.nixlore.dev>
References: <237190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237190#issuecomment-1586164081
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is already covered by #222536. We can theoretically merge this small change first if we don't want to go forward with the big PR in the near future to at least enable WiFi 6 for users.

I'll keep this for now, partially since I also hope to see RFC 42 in #222536 after all (see my comment) :)

> For completeness I'd also set `CONFIG_IEEE80211AX=y` for `wpa_supplicant` to allow connecting.

Good point. Done!
