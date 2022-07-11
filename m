From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-22.05] python310Packages.pip: 22.0.4 -> 22.1.2
Date: Mon, 11 Jul 2022 10:07:24 +0000
Message-ID: <178766.c1180207394@nixpkgs.nixlore.dev>
In-Reply-To: <178766@nixpkgs.nixlore.dev>
References: <178766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178766#issuecomment-1180207394
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pip-tools` regressed in tests, on all platforms: https://hydra.nixos.org/log/g7w6bx04cjx4rs7ccbdyvm16xgq39a23-python3.9-pip-tools-6.6.1.drv

(I don't know if it's even an important-ish package.)
