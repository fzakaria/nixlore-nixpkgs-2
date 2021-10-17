From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_flatpak:_1.10.2_=E2=86=92_1.12.2?=
Date: Sun, 17 Oct 2021 16:50:50 +0000
Message-ID: <141913.c945157737@nixpkgs.nixlore.dev>
In-Reply-To: <141913@nixpkgs.nixlore.dev>
References: <141913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141913#issuecomment-945157737
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [prune test](https://github.com/flatpak/flatpak/blob/1.12.2/tests/test-prune.sh#L113) does not look like it would be caused by our changes. Either it is an upstream bug or we need to update ostree. I would not worry about it too much, though – not all tests have been passing since the 1.10 update so we should only check that this update did not increase the breakage.
