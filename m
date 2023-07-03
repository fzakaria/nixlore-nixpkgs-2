From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kde-frameworks: 5.96 -> 5.97
Date: Mon, 03 Jul 2023 07:36:41 +0000
Message-ID: <186605.c1617537427@nixpkgs.nixlore.dev>
In-Reply-To: <186605@nixpkgs.nixlore.dev>
References: <186605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186605#issuecomment-1617537427
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Finally, org.freedesktop.secrets in KWallet!

Any idea how to use it? KWallet doesn't provide dbus service for it. I tried to create it like described in [arch wiki](https://wiki.archlinux.org/title/KDE_Wallet#Automatic_D-Bus_activation) but kwalletd just segfaults this way.
