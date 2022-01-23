From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: The unique option `system.build.installBootLoader' is defined multiple times.
Date: Sun, 23 Jan 2022 22:25:43 +0000
Message-ID: <156373.c1019580139@nixpkgs.nixlore.dev>
In-Reply-To: <156373@nixpkgs.nixlore.dev>
References: <156373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156373#issuecomment-1019580139
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I went back through the git history of my config and the `boot` block was effectively there from the very beginning, so I probably copied it from somewhere without full understanding. Since grub was apparently winning anyway I've removed the `systemd-boot.enable = true;` line and all seems to be well now. Thanks for the fast responses.

Regarding the error message: I don't think it's clear (without digging into the source) that the last entry was winning before. But that seems a moot point now anyway.
