From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] libminc: 2.4.03 -> unstable-2020-07-17
Date: Tue, 06 Oct 2020 19:48:51 +0000
Message-ID: <93675.c704514758@nixpkgs.nixlore.dev>
In-Reply-To: <93675@nixpkgs.nixlore.dev>
References: <93675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93675#issuecomment-704514758
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lheckemann turns out the tests can't be run in parallel (and `enableParallelBuilding` doesn't control `ctest`); see https://github.com/BIC-MNI/libminc/issues/110.  Anyway, good to go now.
