From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gtk3:_3.24.33-2022-03-11_=E2=86=92_3.24.34?=
Date: Sun, 22 May 2022 06:16:57 +0000
Message-ID: <173902.c1133827188@nixpkgs.nixlore.dev>
In-Reply-To: <173902@nixpkgs.nixlore.dev>
References: <173902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173902#issuecomment-1133827188
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, overlooked that the commit message did not contain attribute name so ofborg did not build it. I asked ofborg to build it on #172616 now, and it does not seem to come from that PR as aarch64-darwin was built succesfully there. I wish Nix printed the actual paths containing the cyclic references (https://github.com/NixOS/nix/issues/481).

cc @NixOS/darwin-maintainers
