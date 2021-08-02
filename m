From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] UHK-agent: Support for Ultimate Hacking Keyboard udev-rules and configuration application
Date: Mon, 02 Aug 2021 19:02:00 +0000
Message-ID: <132420.r720494469@nixpkgs.nixlore.dev>
In-Reply-To: <132420@nixpkgs.nixlore.dev>
References: <132420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132420#pullrequestreview-720494469
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Welcome aboard

Result of `nixpkgs-review pr 132420` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- uhk-agent

> I am unsure whether and where I have to add more documentation about it, eg. to document the needed settings in the configuratiuon.nix

I think the best approach here is code rather than documentation: a simple NixOS module with a high-level option, similar to [what I did for one of my keeb](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/hardware/keyboard/teck.nix). This can also be pushed back to a future PR.
