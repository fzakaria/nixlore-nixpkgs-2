From: "TredwellGit" <TredwellGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromium: build with upstream llvm & PGO
Date: Mon, 26 Oct 2020 21:55:44 +0000
Message-ID: <101786.c716845763@nixpkgs.nixlore.dev>
In-Reply-To: <101786@nixpkgs.nixlore.dev>
References: <101786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101786#issuecomment-716845763
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am under the impression that https://github.com/NixOS/nixpkgs/pull/101467 already does this.
https://source.chromium.org/chromium/chromium/src/+/master:build/config/compiler/pgo/pgo.gni will set `chrome_pgo_phase = 2` when `is_official_build == true`. https://source.chromium.org/chromium/chromium/src/+/master:build/config/compiler/pgo/BUILD.gn;l=58 downloads PGO profiles.
