From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pyopenssl: 22.0.0 -> 22.1.0
Date: Sat, 19 Nov 2022 07:40:01 +0000
Message-ID: <198969.c1320826019@nixpkgs.nixlore.dev>
In-Reply-To: <198969@nixpkgs.nixlore.dev>
References: <198969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198969#issuecomment-1320826019
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke aioquic: https://hydra.nixos.org/build/199044898
It looks like upstream knows: https://github.com/aiortc/aioquic/commit/3930580b50831a034d21ee4689362188b21a4d6a

EDIT: resolved later.
