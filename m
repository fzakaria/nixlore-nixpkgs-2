From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt5.qtbase: fix cross
Date: Sun, 27 Aug 2023 04:49:54 +0000
Message-ID: <227900.c1694569270@nixpkgs.nixlore.dev>
In-Reply-To: <227900@nixpkgs.nixlore.dev>
References: <227900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227900#issuecomment-1694569270
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another issue with this PR is that it breaks build of qtbase on x86_64-darwin &ndash; and you could've seen the error on ofBorg already.  Hydra: https://hydra.nixos.org/build/232824447/nixlog/2/tail
