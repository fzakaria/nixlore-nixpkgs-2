From: "kchibisov" <kchibisov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Won't boot when root on raid0 with `boot.initrd.systemd=true`
Date: Mon, 05 Dec 2022 02:36:30 +0000
Message-ID: <199551.c1336652009@nixpkgs.nixlore.dev>
In-Reply-To: <199551@nixpkgs.nixlore.dev>
References: <199551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199551#issuecomment-1336652009
X-GitHub-Login: kchibisov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `by-uuid` stuff is brought by udev so if you don't start udev and wait for it to enumerate stuff you won't have by-uuid labels. I think I've tried without them, but maybe I was doing it wrong. Though, it's not like I need systemd in initrd that badly on this system.
