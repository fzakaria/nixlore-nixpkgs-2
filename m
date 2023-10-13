From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_Partially_revert_"haskellPackages.mkDerivation:?= =?utf-8?q?_propagate_pc_deps_for=E2=80=A6?=
Date: Fri, 13 Oct 2023 15:42:05 +0000
Message-ID: <260907.c1761726244@nixpkgs.nixlore.dev>
In-Reply-To: <260907@nixpkgs.nixlore.dev>
References: <260907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260907#issuecomment-1761726244
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverting this will certainly break more than fix packages. Can you explain how the change breaks the package in question? Have you tried using `__onlyPropagateKnownPkgConfigModules = true`?
