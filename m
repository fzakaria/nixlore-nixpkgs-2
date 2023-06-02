From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hostapd: rewrite to support multi-AP, WiFi 6, password from file, and more
Date: Fri, 02 Jun 2023 15:48:57 +0000
Message-ID: <222536.c1573953081@nixpkgs.nixlore.dev>
In-Reply-To: <222536@nixpkgs.nixlore.dev>
References: <222536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222536#issuecomment-1573953081
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hostapd documentation is inexistent and I don't have the logs anymore, but I recall that if you specify the channel width with `vht_oper_chwidth` you also need to (re)compute the `vht_oper_centr_freq_seg0_idx` and `vht_oper_centr_freq_seg1_idx`.
It doesn't look like you can do that from this module, though: does this make `operatingChannelWidth` useless?
