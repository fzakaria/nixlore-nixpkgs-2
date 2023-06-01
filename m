From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: backport patches fixing mount on older kernels
Date: Thu, 01 Jun 2023 09:03:41 +0000
Message-ID: <235344.c1571644921@nixpkgs.nixlore.dev>
In-Reply-To: <235344@nixpkgs.nixlore.dev>
References: <235344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235344#issuecomment-1571644921
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the minimally invasive workaround I ended up with: https://gitlab.com/K900/nix/-/blob/master/hacks/orangepi5/old-kernel.nix

It only works as far as getting things booting though.
