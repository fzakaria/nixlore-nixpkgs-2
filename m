From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libdivsufsort: fix cross-compilation
Date: Tue, 01 Aug 2023 17:08:34 +0000
Message-ID: <246588.c1660757406@nixpkgs.nixlore.dev>
In-Reply-To: <246588@nixpkgs.nixlore.dev>
References: <246588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246588#issuecomment-1660757406
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you compare output on x86 (e.g. with diffoscope)? Adding cmake will probably change the build process, so keep in mind that this may break things. Also consider building some reverse dependencies
