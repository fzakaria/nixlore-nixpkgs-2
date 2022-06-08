From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.black: disable test on aarch64-linux
Date: Wed, 08 Jun 2022 20:39:32 +0000
Message-ID: <176410.c1150390418@nixpkgs.nixlore.dev>
In-Reply-To: <176410@nixpkgs.nixlore.dev>
References: <176410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176410#issuecomment-1150390418
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternatively I can think of simply disabling more/all tests in the `black` build, for now.  Perhaps just on aarch64-linux even, as other platforms apparently don't suffer from it on Hydra.
