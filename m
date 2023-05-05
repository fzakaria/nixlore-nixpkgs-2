From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensearch: 2.6.0 -> 2.7.0
Date: Fri, 05 May 2023 19:40:25 +0000
Message-ID: <230115.c1536695676@nixpkgs.nixlore.dev>
In-Reply-To: <230115@nixpkgs.nixlore.dev>
References: <230115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230115#issuecomment-1536695676
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a little confused how this package downloads the `-linux-x64.tar.gz` version and then claims `platforms.unix` support. There's at least one native `.so` in that tarball (`libopensearchknn_*.so`)
