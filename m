From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `ccache` from `pkgs.pkgsCross.gnu32` fails tests on a x86-64 host
Date: Sun, 30 Jul 2023 10:56:19 +0000
Message-ID: <149880.c1657107853@nixpkgs.nixlore.dev>
In-Reply-To: <149880@nixpkgs.nixlore.dev>
References: <149880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149880#issuecomment-1657107853
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've encountered the same issue - not with `pkgsCross.*.ccache`, but with `pkgsCross.*.buildPackages.ccache`, more precisely `pkgsCross.aarch64-multiplatform.buildPackages.ccache` (ccache wrapper correctly uses buildPackages).

Edit: fixed
