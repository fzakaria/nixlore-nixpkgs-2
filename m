From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/networkd: add networkd-global useDHCP option
Date: Sat, 08 Jul 2023 18:23:11 +0000
Message-ID: <242158.c1627452021@nixpkgs.nixlore.dev>
In-Reply-To: <242158@nixpkgs.nixlore.dev>
References: <242158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242158#issuecomment-1627452021
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I occasionally play with weird network setups, my machines have a variable amount of ethernet adapters and NetworkManager is great with all of that.

You can use NetworkManager and have `networking.useDHCP` set.

Anyway if this is meant for the initrd, we should definitely have it tested in initrd.
