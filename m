From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vault: 1.14.1 -> 1.14.2
Date: Mon, 11 Sep 2023 20:38:35 +0000
Message-ID: <253783.c1714545007@nixpkgs.nixlore.dev>
In-Reply-To: <253783@nixpkgs.nixlore.dev>
References: <253783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253783#issuecomment-1714545007
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, the vendorHash apparently isn't reproducible on darwin (seen on ofBorg as well), which causes failures on all platforms on Hydra, due to the way that fixed-output derivations get cached: https://hydra.nixos.org/build/234771009
