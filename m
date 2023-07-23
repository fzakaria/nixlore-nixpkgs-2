From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] koreader: 2022.08 -> 2023.04
Date: Sun, 23 Jul 2023 23:40:28 +0000
Message-ID: <230938.c1646990844@nixpkgs.nixlore.dev>
In-Reply-To: <230938@nixpkgs.nixlore.dev>
References: <230938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230938#issuecomment-1646990844
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pardon the bump: i saw discussion about a from-source build in this PR so if anyone wants to pursue that i've got a working version over [here](https://github.com/nix-community/nur-combined/blob/0d2780d416a8d4109e906450787724d9305f27c7/repos/colinsane/pkgs/additional/koreader-from-src/default.nix). its approach is to include all of KOreader's dependencies in `srcs` and then let KOreader build everything from source as it ordinarily would, just without net requests.

i suspect it needs an update script for that approach to be maintainable, and i haven't inspected the closure to make sure it's not holding onto any refs that it shouldn't. not sure i'll get around to those things anytime soon, but if anyone else has the drive to take it across the finish line i'm happy to assist/review/test.
