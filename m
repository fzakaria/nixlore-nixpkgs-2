From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.09, regression] LUKS2 password not accepted on boot
Date: Thu, 01 Jul 2021 21:37:23 +0000
Message-ID: <102665.c872566646@nixpkgs.nixlore.dev>
In-Reply-To: <102665@nixpkgs.nixlore.dev>
References: <102665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102665#issuecomment-872566646
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To finally solve this (original issue): Discard/TRIM is incompatible with authenticated encryption and was silently ignored before. Upstream info: https://gitlab.com/cryptsetup/cryptsetup/-/issues/420#note_353552952
So, the warning is actually a bugfix, not a regression.
