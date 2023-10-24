From: "MarkRijckenberg" <MarkRijckenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ripgrep-all
Date: Tue, 24 Oct 2023 09:36:02 +0000
Message-ID: <250306.c1776863089@nixpkgs.nixlore.dev>
In-Reply-To: <250306@nixpkgs.nixlore.dev>
References: <250306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250306#issuecomment-1776863089
X-GitHub-Login: MarkRijckenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had this issue with ripgrep-all when trying to upgrade from NixOS 23.05 to unstable. As a workaround/mitigation strategy, I installed `config.nur.repos.fliegendewurst.ripgrep-all` to get NixOS upgraded to unstable.

So I'm using ripgrep-all 0.9.7-alpha.0 from nur....

Contents of my /nix/store:

-r--r--r-- 2 root root 4.1K Jan  1  1970 xgfijrdsgsp9r8jf77m18dr4lyifzf6l-ripgrep-all-0.9.7-infdev-vendor.tar.gz.drv
-r--r--r-- 2 root root 4.0K Jan  1  1970 jcpsrykb4r2q2yi6hp444lrb5wckq3yz-ripgrep-13.0.0-vendor.tar.gz.drv
-r--r--r-- 2 root root 4.2K Jan  1  1970 dc1m3gfpvr0xzyxlha729bj4whvhnb1n-ripgrep-all-0.9.7-infdev.drv
-r--r--r-- 2 root root 4.2K Jan  1  1970 49gqfknllbfj9p8hg9iqivzbhk42ah3g-ripgrep-all-0.9.7-infdev.drv
-r--r--r-- 2 root root 3.9K Jan  1  1970 155qhfj2zr7a7p1dz2qrb870sh0vm57w-ripgrep-13.0.0.drv
