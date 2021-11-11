From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Add support for Plasma Mobile
Date: Thu, 11 Nov 2021 22:21:19 +0000
Message-ID: <121345.c966667158@nixpkgs.nixlore.dev>
In-Reply-To: <121345@nixpkgs.nixlore.dev>
References: <121345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121345#issuecomment-966667158
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For some reason, the green notification led does not go out after booting

I don't know if there's a service that handles LEDs in Plasma Mobile. The green LED is simply the default state from Linux's initialization.

> For some reason, the green notification led does not go out after booting

Could be missing fonts.

With all the hardware working (except for flashlight / notification LEDs), it's looking good I guess.

A thing to do would be checking if upstream manages LEDs, and how, and why it doesn't work if so.
