From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitmask-vpn: init at 0.21.6
Date: Thu, 16 Sep 2021 15:05:03 +0000
Message-ID: <137247.c920984514@nixpkgs.nixlore.dev>
In-Reply-To: <137247@nixpkgs.nixlore.dev>
References: <137247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137247#issuecomment-920984514
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't run with a normal desktop manager, nor have a systray.... so this is hard for me to test in my native setup.

@tomberek, hm, I tried to use `riseup-vpn --start-vpn on` but to no avail, log strangely says:
```
2021/09/16 16:11:56 -start-vpn should be 'on' or 'off'
```
So I don't see how you could use `riseup-vpn` without using the systray.
FYI, Riseup's VPN can be used without that client, for instance I've put the config I'm using in the intro message of https://github.com/NixOS/nixpkgs/pull/109643 

> As for the comments, they can go into meta or just raw Nix comments.

I've added comments to `meta.longDescription`.
