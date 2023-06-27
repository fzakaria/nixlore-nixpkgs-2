From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newlib: fix build of nano variant on non-ARM architectures
Date: Tue, 27 Jun 2023 22:44:01 +0000
Message-ID: <239561.c1610318701@nixpkgs.nixlore.dev>
In-Reply-To: <239561@nixpkgs.nixlore.dev>
References: <239561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239561#issuecomment-1610318701
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I can still successfully build `pkgsCross.aarch64-multiplatform.newlib` even though the output is empty. I also can't figure out why the `find(1)` based check doesn't work as it should.
