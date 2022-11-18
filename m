From: "waldheinz" <waldheinz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot: installation hard-fails when no bootloader was previously installed
Date: Fri, 18 Nov 2022 10:06:52 +0000
Message-ID: <201677.c1319791117@nixpkgs.nixlore.dev>
In-Reply-To: <201677@nixpkgs.nixlore.dev>
References: <201677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201677#issuecomment-1319791117
X-GitHub-Login: waldheinz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I modified the code in question I focused on keeping the original functionality while fixing only the bug at hand. So I really can't tell what's the reason for doing the `NIXOS_INSTALL_BOOTLOADER` dance, maybe someone was surprised that his bootloader was replaced when he just wanted to change his NixOS installation? I think which is the outcome of "least surprise" is not entirely clear in this case. 

I fully agree that there is room for improvement with the UX / error message in this case, though. Also, I think switching the bootloader is a rare enough endeavor for 99.9% of the users that the minor inconvenience of having that env variable set (or passing the `--install-bootloader` argument) seems acceptable.
