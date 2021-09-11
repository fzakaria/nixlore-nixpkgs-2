From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa doesn't cross-compile anymore
Date: Sat, 11 Sep 2021 14:02:09 +0000
Message-ID: <136926.c917412678@nixpkgs.nixlore.dev>
In-Reply-To: <136926@nixpkgs.nixlore.dev>
References: <136926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136926#issuecomment-917412678
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But our LLVM is built with LLVM_ENABLE_RTTI.  llvm-config-native --has-rtti
> does indeed print "NO".  So probably something else needs to be fixed in
> LLVM?

Wondering if this may be a similar issue to <https://github.com/NixOS/nixpkgs/issues/127505>.
