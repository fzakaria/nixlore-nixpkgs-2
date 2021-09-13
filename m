From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4: Can't mount SD card during boot [new model]
Date: Mon, 13 Sep 2021 20:56:17 +0000
Message-ID: <135828.c918569149@nixpkgs.nixlore.dev>
In-Reply-To: <135828@nixpkgs.nixlore.dev>
References: <135828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135828#issuecomment-918569149
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, here's another thing I haven't actually looked into: it's entirely possible the firmware patches more than just this one node, and it's technically entirely possible for them to start patching even more nodes in a firmware update, as Raspbian (and seemingly most others) just trust the firmware provided DT.
