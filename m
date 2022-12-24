From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: 3.24.3 -> 3.25.1
Date: Sat, 24 Dec 2022 21:24:21 +0000
Message-ID: <206799.c1364585359@nixpkgs.nixlore.dev>
In-Reply-To: <206799@nixpkgs.nixlore.dev>
References: <206799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206799#issuecomment-1364585359
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Specifically, the Darwin X86 is failing because of some timeout building LLVM; so, this is not directly related to Cmake.

The ofborg builds on the other three platforms - two Linuces and the Darwin ARM - worked well.
