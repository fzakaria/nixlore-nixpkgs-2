From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.09, regression] LUKS2 password not accepted on boot
Date: Wed, 04 Nov 2020 08:57:36 +0000
Message-ID: <102665.c721601350@nixpkgs.nixlore.dev>
In-Reply-To: <102665@nixpkgs.nixlore.dev>
References: <102665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102665#issuecomment-721601350
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wamserma 20.09 should be on cryptsetup 2.3.3, master is on 2.3.4.

The default kernel on 20.09 is still 5.4.x, but these release notes are about dm-integrity.

Can you copy-paste the exact error message here you get shown? That might help seeing what broke here.

I'd also be curious about the kernel you're using, and whether switcihing to `linux_latest` works this around.
