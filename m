From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ld.gold is missing for `pkgsCross.riscv64.buildPackages.bintools`
Date: Mon, 26 Dec 2022 12:45:36 +0000
Message-ID: <207672.c1365144046@nixpkgs.nixlore.dev>
In-Reply-To: <207672@nixpkgs.nixlore.dev>
References: <207672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207672#issuecomment-1365144046
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then we should accept the second solution: mark `pkgsCross.riscv64.buildPackages.bintools.bintools.hasGold` as false, we should also double check the availability of gold on other ELF platforms.
