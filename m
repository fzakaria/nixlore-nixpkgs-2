From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] torchvision: fix #217878; migrate to cudaPackages
Date: Thu, 09 Mar 2023 18:40:19 +0000
Message-ID: <218035.c1462581531@nixpkgs.nixlore.dev>
In-Reply-To: <218035@nixpkgs.nixlore.dev>
References: <218035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218035#issuecomment-1462581531
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ok, yeah in that case we should wait until [pytorch/pytorch#91122](https://github.com/pytorch/pytorch/issues/91122) is resolved. Curious what this all has to do with the gcc upgrade though?

That's my bad -- I misinterpreted your comment about cudaPackages_12 and GCC 12 (https://github.com/NixOS/nixpkgs/pull/218035#issuecomment-1448388695) to mean "we should make that the default." Sorry!
