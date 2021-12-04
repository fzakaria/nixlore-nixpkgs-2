From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_13.compiler-rt: fix aarch32 patch
Date: Sat, 04 Dec 2021 17:01:59 +0000
Message-ID: <148602.c986058736@nixpkgs.nixlore.dev>
In-Reply-To: <148602@nixpkgs.nixlore.dev>
References: <148602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148602#issuecomment-986058736
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, the above was maybe a bad example since it's armv6l... Though fwiw the platform I've been testing with is armv6-m and does work.

@ofborg build pkgsCross.armv7l-hf-multiplatform.llvmPackages_13.compiler-rt
