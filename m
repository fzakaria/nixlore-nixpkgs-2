From: "Minion3665" <Minion3665@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS user passwords lost when rebooting
Date: Wed, 14 Sep 2022 14:46:03 +0000
Message-ID: <191190.c1246878703@nixpkgs.nixlore.dev>
In-Reply-To: <191190@nixpkgs.nixlore.dev>
References: <191190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191190#issuecomment-1246878703
X-GitHub-Login: Minion3665
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This seem to be expected behavior when `mutableUsers = false` is set, but i don't think i have that set.

Your code does seem to have `mutableUsers = false` set, try changing that and come back if there's still an issue

https://codeberg.org/davidak/nixos-config/src/commit/b7eaf83737320ec2d1586eb4e7c85a7730e7d52c/machines/atomic/configuration.nix#L122
