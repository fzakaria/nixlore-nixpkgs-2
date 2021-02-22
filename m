From: "bb2020" <bb2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wpa_supplicant: allow both imperative and declarative networks
Date: Mon, 22 Feb 2021 20:10:58 +0000
Message-ID: <113716.c783642967@nixpkgs.nixlore.dev>
In-Reply-To: <113716@nixpkgs.nixlore.dev>
References: <113716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113716#issuecomment-783642967
X-GitHub-Login: bb2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it should work like this;
`supplicant."wlan0".configFile.path = "/etc/wpa_suppliant.conf"`
`supplicant."wlan0".extraConf = '' network={ ssid="test" psk="1234" } '';`

It is kinda hacky, but seems like a quick solution.
