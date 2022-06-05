From: "helium18" <helium18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grapejuice: 4.10.2 -> 5.1.1
Date: Sun, 05 Jun 2022 14:41:44 +0000
Message-ID: <176384.c1146817017@nixpkgs.nixlore.dev>
In-Reply-To: <176384@nixpkgs.nixlore.dev>
References: <176384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176384#issuecomment-1146817017
X-GitHub-Login: helium18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to BrinkerVII, `xrandr` is optional and it doesn't work on Wayland, so grapejuice falls back to info from `lspci`. I'm replacing `xrandr` with `pciutils` (still builds and works fine)
