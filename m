From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CUPS cannot print to network printer due to mdns timeouts
Date: Sat, 17 May 2025 06:03:45 +0000
Message-ID: <118628.c2888120210@nixpkgs.nixlore.dev>
In-Reply-To: <118628@nixpkgs.nixlore.dev>
References: <118628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118628#issuecomment-2888120210
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is your value of `services.avahi.nssmdns6`? What's the output of `grep hosts /etc/nsswitch.conf`?

Does it help to set `services.avahi.nssmdns6` or `services.avahi.ipv6` to `false`?
