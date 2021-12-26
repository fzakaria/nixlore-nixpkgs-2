From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librsvg: fix cross compilation
Date: Sun, 26 Dec 2021 01:06:44 +0000
Message-ID: <151184.c1001090102@nixpkgs.nixlore.dev>
In-Reply-To: <151184@nixpkgs.nixlore.dev>
References: <151184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151184#issuecomment-1001090102
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When cross-building librsvg from master it compiles, so I'm not sure what this solves. Is this PR maybe obsoleted by some other change?

Rust targets only slightly differs from nixpkgs targets, thus for aarch64-linux it crosses out of the box, but that's not the case for riscv64-linux.
