From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpa_supplicant: use unique IDs for networks and credentials
Date: Sat, 19 Feb 2022 22:14:19 +0000
Message-ID: <158505.r887970904@nixpkgs.nixlore.dev>
In-Reply-To: <158505@nixpkgs.nixlore.dev>
References: <158505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158505#pullrequestreview-887970904
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applied this to my tracking branch and rebuilt my system with this. While everything seems to work fine, `wpa_cli list_networks` (and also `wpa_gui`) list each declaratively configured SSID twice when using `allowAuxiliaryImperativeNetworks = true;`.

also cc @rnhmjoj
