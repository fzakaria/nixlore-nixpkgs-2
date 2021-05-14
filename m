From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CUPS cannot print to network printer due to mdns timeouts
Date: Fri, 14 May 2021 10:28:14 +0000
Message-ID: <118628.c841158874@nixpkgs.nixlore.dev>
In-Reply-To: <118628@nixpkgs.nixlore.dev>
References: <118628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118628#issuecomment-841158874
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wanted to link this issue from the [wiki](https://nixos.wiki/wiki/Printing#Client_.28Linux.29) and found that @Juanibiapina added there a comment suggesting that he might have the same problem. @Juanibiapina, does the above workaround make your setup work without restarting cups after booting?

If yes, I'd update your comment, because it's not accurate. The `nssmdns` is not needed, because it is pulled in by `services.avahi.nssmdns = true;` mentioned on the previous line.
