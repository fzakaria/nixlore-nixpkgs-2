From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add llvm packages 15
Date: Tue, 24 Jan 2023 12:51:35 +0000
Message-ID: <209536.c1401896870@nixpkgs.nixlore.dev>
In-Reply-To: <209536@nixpkgs.nixlore.dev>
References: <209536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209536#issuecomment-1401896870
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

works on my second try with `nix-build . -A clang_15`
first i used `nix-build . -A flutter-engine` which builds clang_15 as dependency

could be an OOM error. i last saw these random "internal compiler error" in qt6.qtwebengine (based on chrome) (#178171), where $NIX_BUILD_CORES is ignored
