From: "CrystalGamma" <CrystalGamma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] KDE Applications: 20.12.0, KDE Frameworks: 5.77, dependencies, patches
Date: Thu, 07 Jan 2021 22:27:03 +0000
Message-ID: <107666.c756425475@nixpkgs.nixlore.dev>
In-Reply-To: <107666@nixpkgs.nixlore.dev>
References: <107666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107666#issuecomment-756425475
X-GitHub-Login: CrystalGamma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream fetch-kde-qt.sh was broken for me, so I wrote this: https://gist.github.com/CrystalGamma/c6a7252219b44cf2c6ddaf5e4c49b6da .
If you're interested, feel free to integrate it; first command line argument is the mirror to fetch the hashes from, second is the path on each of the mirrors, which is written to the srcs.nix, third is the path to the srcs.nix to write to.
