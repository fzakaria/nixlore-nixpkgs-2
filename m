From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libbpf: 0.8.1 -> 1.0.0
Date: Thu, 25 Aug 2022 11:39:35 +0000
Message-ID: <187978.c1227144274@nixpkgs.nixlore.dev>
In-Reply-To: <187978@nixpkgs.nixlore.dev>
References: <187978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187978#issuecomment-1227144274
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pahole 1.24 got released last week and builds fine with libbpf 1.0.0 -- on the other hand it does not build with libbpf 0.8.0 (btf.h too old) so we need to upgrade both together.

@saschagrunert can you pick https://github.com/NixOS/nixpkgs/compare/master...martinetd:nixpkgs:libbpf_1.0 up ?
