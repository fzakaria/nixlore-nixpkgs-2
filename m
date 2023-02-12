From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dolphin-emu: remove stable, 5.0-17995 -> 5.0-18498
Date: Sun, 12 Feb 2023 20:32:02 +0000
Message-ID: <216019.r1294779853@nixpkgs.nixlore.dev>
In-Reply-To: <216019@nixpkgs.nixlore.dev>
References: <216019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216019#pullrequestreview-1294779853
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think removing stable version at this point makes sense, it's an ancient release, nobody should be using it, and at this point pretty much every other Linux distribution (Arch, Debian, Fedora, Gentoo, GUIX, Mageia, openSUSE, Solus, Ubuntu, Flathub packages) only provides a development version of Dolphin. Once Dolphin 6.0 gets released we may want to start to distribute stable versions by default, but in current state there is no reason to maintain old version.

As for the change itself, it works, and it's neat that Dolphin can detect external mGBA now :).

Reviewed-by: sugar700 <sugar700@users.noreply.github.com>
