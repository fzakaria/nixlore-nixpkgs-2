From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tests/plotinus, or NixOS environment variables can not be merged
Date: Tue, 15 Jun 2021 22:43:20 +0000
Message-ID: <122244.c861882495@nixpkgs.nixlore.dev>
In-Reply-To: <122244@nixpkgs.nixlore.dev>
References: <122244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122244#issuecomment-861882495
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or do something like what's done for systemd's `unitConfig` and consorts, i.e. our own type with custom merge semantics:

https://github.com/NixOS/nixpkgs/blob/99d6ee52b1f6b1a887eb6ca7796a3e75a56e60c4/nixos/modules/system/boot/systemd-unit-options.nix#L18-L28
