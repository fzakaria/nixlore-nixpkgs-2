From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireless: disable SAE by default
Date: Tue, 28 Dec 2021 18:22:32 +0000
Message-ID: <152443.c1002228779@nixpkgs.nixlore.dev>
In-Reply-To: <152443@nixpkgs.nixlore.dev>
References: <152443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152443#issuecomment-1002228779
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The wpa_supplicant is a low level interface to configuring WLAN connections, so I do think that it can be expected, since the errors stems from our misleading default.

> Then they should probably use a frontend (like NM) that takes care of that abstraction for them.

The `networking.wireless` module is actually pretty high-level and it barely mentions being wpa_supplicant.
