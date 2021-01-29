From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvpx: 1.7.0 -> 1.9.0
Date: Fri, 29 Jan 2021 15:56:53 +0000
Message-ID: <100210.c769889210@nixpkgs.nixlore.dev>
In-Reply-To: <100210@nixpkgs.nixlore.dev>
References: <100210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100210#issuecomment-769889210
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Never mind, I [found a patch for libav](https://github.com/shirkdog/hardenedbsd-ports/blob/master/multimedia/libav/files/patch-libavcodec_libvpx.c). It looks reasonable, and it works for building against libvpx >= 1.8, so I'll open up a pull request to add that against libav instead.
