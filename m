From: "jamagin" <jamagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DHCP in initrd does not wait for network device to appear
Date: Mon, 05 Apr 2021 23:34:30 +0000
Message-ID: <98741.c813709416@nixpkgs.nixlore.dev>
In-Reply-To: <98741@nixpkgs.nixlore.dev>
References: <98741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98741#issuecomment-813709416
X-GitHub-Login: jamagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correct.  I'm experiencing it on fairly vanilla x86_64 hardware, supermicro M11SDV-4CT-LN4F, 4 interfaces using the "igb" driver, my ethernet connection is on eth0.  I don't have a log/screenshot handy, but the symptom is essentially the same as the OP.

I attempted @matthias-t 's workaround, but
```
error: attempt to call something which is not a function but a set, at /etc/nixos/configuration.nix:13:28
```
Maybe that usage is no longer correct?  I'm on `20.09.3588.d395190b24b (Nightingale)`
