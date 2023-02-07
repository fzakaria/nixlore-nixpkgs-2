From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: multiple windows of nemo closing together, turns out to be crashed
Date: Tue, 07 Feb 2023 15:00:23 +0000
Message-ID: <212740.c1420917201@nixpkgs.nixlore.dev>
In-Reply-To: <212740@nixpkgs.nixlore.dev>
References: <212740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212740#issuecomment-1420917201
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you try adding `cinnamon.nemo` to `environment.systemPackages` ([reason](https://nixos.wiki/wiki/Debug_Symbols#NixOS)) instead?

https://github.com/linuxmint/nemo/blob/4ee50c85760f6b7c2566310510597e02484f9731/libnemo-private/nemo-icon-container.c#L2741 Pretty fun though, it happens even without triggering the 'search window'. I just open and close the nemo, and do nothing else.
