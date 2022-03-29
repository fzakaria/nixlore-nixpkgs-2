From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: fix mips64 abi detection when not cross compiling
Date: Tue, 29 Mar 2022 22:19:34 +0000
Message-ID: <165746.c1082425433@nixpkgs.nixlore.dev>
In-Reply-To: <165746@nixpkgs.nixlore.dev>
References: <165746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165746#issuecomment-1082425433
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build pkgsCross.mips64el-linux-gnuabi64.openssl pkgsCross.mips64el-linux-gnuabin32.openssl
