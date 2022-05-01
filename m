From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-updates: package cryptonite breaks with static RTS
Date: Sun, 01 May 2022 07:23:55 +0000
Message-ID: <131652.c1114157312@nixpkgs.nixlore.dev>
In-Reply-To: <131652@nixpkgs.nixlore.dev>
References: <131652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131652#issuecomment-1114157312
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the recent changes I made cryptonite seems to build. On the unstable channel you just have to build: `pkgsStatic.haskellPackages.cryptonite`
