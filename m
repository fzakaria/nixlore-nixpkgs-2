From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DPDK building fails on arm64
Date: Fri, 14 Jan 2022 02:29:55 +0000
Message-ID: <154492.c1012693332@nixpkgs.nixlore.dev>
In-Reply-To: <154492@nixpkgs.nixlore.dev>
References: <154492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154492#issuecomment-1012693332
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try `nix-channel --update`. I just tested that the patch fixes aarch64-linux build on the stable 21.11 channel as well, so let's also backport it.
