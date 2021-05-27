From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/{sway,cage,cagebreak}: Fix the tests on aarch64-linux
Date: Thu, 27 May 2021 19:35:59 +0000
Message-ID: <124688.c849888161@nixpkgs.nixlore.dev>
In-Reply-To: <124688@nixpkgs.nixlore.dev>
References: <124688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124688#issuecomment-849888161
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cool :) I've finalized the patch, updated the commit message, and ran `nix-build -A pkgsi686Linux.nixosTests.sway`. So if CI passes this should be good to go.
Edit: Oh, wow, CI is currently pretty fast :) Also: QEMU is still amazing!
