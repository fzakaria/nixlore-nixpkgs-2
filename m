From: "socksy" <socksy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 20.03 -> 20.09: Unexpected change in behaviour of wpa_supplicant
Date: Sun, 22 Nov 2020 00:17:34 +0000
Message-ID: <102457.c731656819@nixpkgs.nixlore.dev>
In-Reply-To: <102457@nixpkgs.nixlore.dev>
References: <102457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102457#issuecomment-731656819
X-GitHub-Login: socksy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If anyone, like me, was looking for the way to get back the old behaviour (until it's possible to have well supported secrets in the nix conf I'd rather not manage my `/etc/wpa_supplicant.conf` — I store those on tarsnap), then it seems that removing `userControlled.enable = true;` is the way forward.

I would strongly support suggestions to document breaking changes in the release notes :+1:
