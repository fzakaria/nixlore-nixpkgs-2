From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lldb: Switch from llvmPackages_latest to llvmPackages
Date: Thu, 18 Mar 2021 14:20:27 +0000
Message-ID: <116736.c801967777@nixpkgs.nixlore.dev>
In-Reply-To: <116736@nixpkgs.nixlore.dev>
References: <116736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116736#issuecomment-801967777
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems like this was intentional: [f396492](https://github.com/NixOS/nixpkgs/commit/f396492e6e16b20802d964c514f3c2f5b72c6744) (#99365).
> @Mic92 the current approach seems very inconsistent to me do we really want it to default to the latest version?

From my understanding we cannot use the latest llvm/clang version because the ecosystem does not work with it, but why does this apply to lldb? LLVM 7 was released in 2018, which is three years ago.
