From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bootspec: Fix cross for nixos-system systemBuilder
Date: Fri, 05 May 2023 15:04:08 +0000
Message-ID: <230027.c1536395954@nixpkgs.nixlore.dev>
In-Reply-To: <230027@nixpkgs.nixlore.dev>
References: <230027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230027#issuecomment-1536395954
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if just using `pkgs.buildPackages.writeCueValidator` would solve the issue. (Sorry for the idle speculation, I really don't know how to use cross, and I don't have an example expression I could test with.)
