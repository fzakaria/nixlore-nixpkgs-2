From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wakeonlan service: use powerUpCommands
Date: Tue, 28 Sep 2021 18:58:25 +0000
Message-ID: <97362.c929537210@nixpkgs.nixlore.dev>
In-Reply-To: <97362@nixpkgs.nixlore.dev>
References: <97362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97362#issuecomment-929537210
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's true, but matching the interface by name isn't reliable. The standard kernel names (ie. `eth0`, `eth1`) tends to flip-flop across reboots and the systemd names (ie. `ens1`) change when adding new hardware or changing BIOS settings. To be really sure the name is stable you have to manually assign the name beforehand using a MAC address anyway.
