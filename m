From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: extlinux doesn't install from nixos-rebuild
Date: Thu, 10 Dec 2020 06:07:48 +0000
Message-ID: <90182.c742264158@nixpkgs.nixlore.dev>
In-Reply-To: <90182@nixpkgs.nixlore.dev>
References: <90182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90182#issuecomment-742264158
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli sure it's an option, but this was an existing VM that I don't want to rebuild.

In any case, the problem is that nixos-rebuild doesn't install the extlinux bootloader, unlike grub and systemd. Is there a reason for this?
