From: "vanschelven" <vanschelven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox: shared clipboard does not work
Date: Wed, 10 Jun 2020 12:14:03 +0000
Message-ID: <89923.c641963368@nixpkgs.nixlore.dev>
In-Reply-To: <89923@nixpkgs.nixlore.dev>
References: <89923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89923#issuecomment-641963368
X-GitHub-Login: vanschelven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Using the provided OVA (https://nixos.org/download.html#nixos-virtualbox) works for me OotB for the bidirectionally shared clipboard on nixOS host as well after enabling it in the machine settings.

Not for me though, with the exact same error (`Error connecting to host service, rc=VERR_NOT_IMPLEMENTED`), which seems to rule out that this is somehow related to my NixOS configuration, although it doesn't quite explain the source of the problem yet.
