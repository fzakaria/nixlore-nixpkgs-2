From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Stop shipping Linux 5.19.12, may damage LCD displays
Date: Thu, 06 Oct 2022 22:01:57 +0000
Message-ID: <194810.c1270743598@nixpkgs.nixlore.dev>
In-Reply-To: <194810@nixpkgs.nixlore.dev>
References: <194810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194810#issuecomment-1270743598
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

5.19.14 is already out on master and release-22.05.
In fact, even `nixos-unstable` contains the fix already: https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/os-specific/linux/kernel/linux-5.19.nix

The channel bump with the kernel update for 22.05 is in progress and finished as soon as https://hydra.nixos.org/build/193816017 has passed.

If you're using 22.05 and having that issue please downgrade either your kernel or your system. Alternatively, you can use a newer `kernelPackages` for `boot.kernelPackages` by importing it from a newer nixpkgs rev (i.e. not a channel).

Nothing actionable to do for the maintainers (for the record, I'm not the only kernel maintainer!), hence closing.
