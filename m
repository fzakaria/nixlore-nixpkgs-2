From: "sweber83" <sweber83@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zigbee2mqtt: 1.28.0 -> 1.28.2
Date: Fri, 18 Nov 2022 17:47:13 +0000
Message-ID: <200996.c1320338619@nixpkgs.nixlore.dev>
In-Reply-To: <200996@nixpkgs.nixlore.dev>
References: <200996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200996#issuecomment-1320338619
X-GitHub-Login: sweber83
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bot seems to do its job now.
Zigbee2mqtt is still broken for us, since we start it via `cli.js`.
https://github.com/Koenkk/zigbee2mqtt/pull/14396
We can either wait for a new release or build a package from the dev branch.
