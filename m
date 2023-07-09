From: "eode" <eode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Byobu doesn't work
Date: Sun, 09 Jul 2023 22:28:34 +0000
Message-ID: <131353.c1627844511@nixpkgs.nixlore.dev>
In-Reply-To: <131353@nixpkgs.nixlore.dev>
References: <131353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131353#issuecomment-1627844511
X-GitHub-Login: eode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if this is reasonably-enough related, but since the bug is "Byobu doesn't work", I'll include it here:

`byobu-enable` and `bobu-launcher-install` (which seem to do the same thing) don't work currently, and instead immediately close the SSH connection.  Changing the command installed in `.profile` from `byobu-launcher` to just `byobu` seems to work fine.
