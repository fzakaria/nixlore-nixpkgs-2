From: "neirenoir" <neirenoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [ledger-live-desktop] Changing TTY required before USB being detected
Date: Sun, 30 Jan 2022 04:20:17 +0000
Message-ID: <156211.c1025065305@nixpkgs.nixlore.dev>
In-Reply-To: <156211@nixpkgs.nixlore.dev>
References: <156211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156211#issuecomment-1025065305
X-GitHub-Login: neirenoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Shouldn't need udev rules manually, they're included with `hardware.ledger.enable`. Do you have that turned on?

Alright, I haven't tested extensively, but after disabling the custom rules, upgrading the system and enabling `hardware.ledger`, it seems to connect to Ledger Live on the first try. I am still having issue having it communicate transactions to Metamask, but I am going to guess it is because my firmware is outdated (and it won't let me update it until I update Ledger Live too; guess I will have to compile it myself), so I will close the issue for now. Thanks for the help!
