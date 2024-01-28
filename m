From: "Sean1708" <Sean1708@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neworking.defaultGateway6 is not stateful across reboots
Date: Sun, 28 Jan 2024 11:43:01 +0000
Message-ID: <138838.c1913567362@nixpkgs.nixlore.dev>
In-Reply-To: <138838@nixpkgs.nixlore.dev>
References: <138838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138838#issuecomment-1913567362
X-GitHub-Login: Sean1708
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure whether it's the same cause or not (I think it's likely to be related at the very least) but I've also noticed that if you disable IPv6 with `networking.enableIPv6 = false;` (at least on an RPi4, haven't tested anything else) and reboot then it'll be enabled again. The only way I've found to redisable it is to rebuild with IPv6 enabled and then rebuild again with it disabled (there's probably a systemd unit I could run but I haven't had been able to figure out which one).
