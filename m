From: "bb2020" <bb2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/swap: allow luks discards if swap discards are enabled
Date: Fri, 23 Jul 2021 10:19:30 +0000
Message-ID: <129408.c885542104@nixpkgs.nixlore.dev>
In-Reply-To: <129408@nixpkgs.nixlore.dev>
References: <129408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129408#issuecomment-885542104
X-GitHub-Login: bb2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this option should be a toggle and named as `swapDevices.<name>.randomEncryption.allowDiscards`. The user may not be informed about unsafety of using `discard` on an encrypted area.
