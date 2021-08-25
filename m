From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsCross.avr.buildPackages.gcc: workaround log limit on hydra
Date: Wed, 25 Aug 2021 19:51:15 +0000
Message-ID: <135692.c905826730@nixpkgs.nixlore.dev>
In-Reply-To: <135692@nixpkgs.nixlore.dev>
References: <135692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135692#issuecomment-905826730
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe dependencies are counted towards the log limit? In any case this (and `pkgsCross.avr.buildPackages.binutils`) has consistently failed on Hydra, so not sure what's going on.
