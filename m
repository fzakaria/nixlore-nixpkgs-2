From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Boot freezes at Starting WPA supplicant
Date: Mon, 16 Jan 2023 13:12:53 +0000
Message-ID: <208881.c1384040289@nixpkgs.nixlore.dev>
In-Reply-To: <208881@nixpkgs.nixlore.dev>
References: <208881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208881#issuecomment-1384040289
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It could be anything: you need to look into the logs of the failed boot to figure this out.
If you've just rebooted into the last good generation, run `journalctl -b -1`, type `/Started WPA` and check if there's any error before or after that line.
