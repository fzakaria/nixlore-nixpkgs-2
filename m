From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Any reason not to support CONFIG_CRYPTO_DEV_CCP by default?
Date: Wed, 23 Sep 2020 07:44:53 +0000
Message-ID: <97962.c697194356@nixpkgs.nixlore.dev>
In-Reply-To: <97962@nixpkgs.nixlore.dev>
References: <97962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97962#issuecomment-697194356
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have found a reason not to enable it: the chip doesn't actually work under Linux. The error message I get is:

~~~
ccp 0000:0c:00.1: enabling device (0000 -> 0002)
ccp 0000:0c:00.1: ccp: unable to access the device: you might be running a broken BIOS.
~~~

This is an ASUS Prime X570-P mainboard, but other users have reported the same issue with other hardware, too.
