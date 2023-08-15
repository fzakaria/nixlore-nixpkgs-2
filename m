From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_agate:_3.3.0_=E2=86=92_3.3.1?=
Date: Tue, 15 Aug 2023 19:39:46 +0000
Message-ID: <248685.c1679497344@nixpkgs.nixlore.dev>
In-Reply-To: <248685@nixpkgs.nixlore.dev>
References: <248685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248685#issuecomment-1679497344
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test failure might be unrelated (it seems like the gmni client itself is segfaulting, not the server under test) but I don't feel super comfortable merging anything that has broken tests. Especially when that's the only test that this service has!

This failure seems very reproducible given that both x86_64-linux and aarch64-linux are failing in exactly the same way. Have you tried rebasing to see if it goes away with a dependency update? If not, maybe you could ask the gmni maintainers for their help (cc @bsima @jb55)
