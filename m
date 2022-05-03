From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_nss=5Flatest:_3.76.1_->_3.78.0;_firefox{,-bin}:?= =?utf-8?q?_99.0.1_->_100.0_=F0=9F=A5=B3_;_firefox-esr:_91.8.0esr_->_91.9.?= =?utf-8?q?0esr?=
Date: Tue, 03 May 2022 09:36:33 +0000
Message-ID: <171332.c1115907721@nixpkgs.nixlore.dev>
In-Reply-To: <171332@nixpkgs.nixlore.dev>
References: <171332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171332#issuecomment-1115907721
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Estimating rebuild amount by counting changed Hydra jobs (parallel=unset).
- 172 x86_64-darwin
- 1230 x86_64-linux

A bit weird, given that I still give the same patch to the ESR release of NSS.
