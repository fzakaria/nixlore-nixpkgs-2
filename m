From: "someplaceguy" <someplaceguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `/run/wrappers` not mounted when `boot.initrd.systemd.enable = true`
Date: Tue, 25 Jul 2023 21:46:21 +0000
Message-ID: <244737.c1650604859@nixpkgs.nixlore.dev>
In-Reply-To: <244737@nixpkgs.nixlore.dev>
References: <244737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244737#issuecomment-1650604859
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the sake of anyone who isn't subscribed to #245089, I have [posted some debug data there](https://github.com/NixOS/nixpkgs/issues/245089#issuecomment-1650603053) that could be helpful in diagnosing this issue as well, since I think they are related and may even have the same root cause, as both of them are caused by systemd unexpectedly unmounting filesystems in the exact same part of the boot process.
