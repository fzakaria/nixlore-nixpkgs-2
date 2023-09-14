From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zxing-cpp updates
Date: Thu, 14 Sep 2023 05:54:25 +0000
Message-ID: <252861.c1718805748@nixpkgs.nixlore.dev>
In-Reply-To: <252861@nixpkgs.nixlore.dev>
References: <252861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252861#issuecomment-1718805748
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is what broke `kaidan` build
https://hydra.nixos.org/build/234981217/nixlog/1/tail
/cc maintainer @astro
Update might help, but trivial bump of version and hash does not lead to success (missing some dependency).
