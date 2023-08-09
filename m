From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: coreutils not on scope at install-grub.pl
Date: Wed, 09 Aug 2023 19:43:09 +0000
Message-ID: <241356.c1672043054@nixpkgs.nixlore.dev>
In-Reply-To: <241356@nixpkgs.nixlore.dev>
References: <241356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241356#issuecomment-1672043054
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The script is indeed missing a coreutils dependency. I'm not sure why it would fail on that line, though.
There are references to `dirname`, `touch`, `mkdir`, `install`, `rm` (all in coreutils) before that line...
It has probably something to do with `nixos-enter`.
