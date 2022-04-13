From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Wed, 13 Apr 2022 15:24:21 +0000
Message-ID: <161788.c1098187317@nixpkgs.nixlore.dev>
In-Reply-To: <161788@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#issuecomment-1098187317
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using grub for bios _and_ efi for consistency is a good point, but i don't know how well it works with efi. This is a decision that should be thought through. There could be arguments for both in regards to boot speed, stability, compatibility, security, ... Not sure how we can find a consensus here with the community. We don't have a product manager that can coordinate that.

As always, we can also have a look what other popular distros use. When it works for them, it should for us.
