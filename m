From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos.tests.boot.biosUsb.x86_64-linux fails on hydra: "cpage out of range (5)"
Date: Wed, 04 May 2022 12:50:41 +0000
Message-ID: <170803.c1117275660@nixpkgs.nixlore.dev>
In-Reply-To: <170803@nixpkgs.nixlore.dev>
References: <170803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170803#issuecomment-1117275660
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also it updates `TimerPort` from 0x40 to 0, and commenting out [that line](https://github.com/coreboot/seabios/blob/dc88f9b72df52b22c35b127b80c487e0b6fca4af/src/hw/timer.c#L132) also seems to fix the issue.
