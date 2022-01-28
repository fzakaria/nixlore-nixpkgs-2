From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtorrentRasterbar-1_1_x: mark as broken on darwin
Date: Fri, 28 Jan 2022 08:58:14 +0000
Message-ID: <157089.c1024012385@nixpkgs.nixlore.dev>
In-Reply-To: <157089@nixpkgs.nixlore.dev>
References: <157089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157089#issuecomment-1024012385
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe wrong file? `libtorrent-rasterbar-2_0_x` seems to build fine on x86_64-darwin [1](https://hydra.nixos.org/job/nixpkgs/trunk/libtorrent-rasterbar.x86_64-darwin)

I am not sure if we still need `libtorrent-rasterbar-1_1_x` actually, it is also broken on other platforms due to #151469 and seems to depend on python2.
