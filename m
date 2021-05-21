From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: use usb-ehci controller instead of piix3-usb-uhci
Date: Fri, 21 May 2021 10:13:06 +0000
Message-ID: <123823.c845844221@nixpkgs.nixlore.dev>
In-Reply-To: <123823@nixpkgs.nixlore.dev>
References: <123823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123823#issuecomment-845844221
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i wonder why the borg test says "no attempt"

These tests aren't enabled for aarch64 for some reason. x86_64 tests are passing.
