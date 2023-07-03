From: "NiklasGollenstede" <NiklasGollenstede@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boot.loader.raspberryPi.uboot: add Raspberry Pi 4 support
Date: Mon, 03 Jul 2023 14:31:29 +0000
Message-ID: <207970.c1618453944@nixpkgs.nixlore.dev>
In-Reply-To: <207970@nixpkgs.nixlore.dev>
References: <207970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207970#issuecomment-1618453944
X-GitHub-Login: NiklasGollenstede
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am inclined to agree, except for one point: adding this implies to people who use that option that other people made it work properly.
Things should work either as intuitively expected or documented. Currently, I'd say the DTB handling (and thus the applicability of config.txt options) is inconsistent. I, at least, could not say what I expect with this implementation, and thus also couldn't document it.
I think it should at least be documented that the behavior is somewhat unknown ("works for me"). (config.txt) options that silently don't apply can be a major source of frustration.

So from my side: yes, merge, but only if the option description includes a disclaimer like: device tree and config.txt options may or may not work as expected.
