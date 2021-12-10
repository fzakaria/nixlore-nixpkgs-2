From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsCross.x86_64-unknown-redox: fix evaluation of stdenv
Date: Fri, 10 Dec 2021 08:45:24 +0000
Message-ID: <149927.c990741884@nixpkgs.nixlore.dev>
In-Reply-To: <149927@nixpkgs.nixlore.dev>
References: <149927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149927#issuecomment-990741884
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The provided "seed" binaries are compiled for Linux, which we then use to compile (on Linux) relibc for whichever host/target platform we want
