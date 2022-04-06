From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] haskellPackages: update stackage and hackage
Date: Wed, 06 Apr 2022 22:07:10 +0000
Message-ID: <167031.c1090857610@nixpkgs.nixlore.dev>
In-Reply-To: <167031@nixpkgs.nixlore.dev>
References: <167031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167031#issuecomment-1090857610
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@L-as `staging-next` has regressed `procex`, it now fails due to a header problem related to gcc/glibc: <https://hydra.nixos.org/build/172196854>
