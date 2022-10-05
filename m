From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/qemu-vm: Use disposable EROFS for store when writableStore = false
Date: Wed, 05 Oct 2022 08:18:03 +0000
Message-ID: <181746.c1268103842@nixpkgs.nixlore.dev>
In-Reply-To: <181746@nixpkgs.nixlore.dev>
References: <181746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181746#issuecomment-1268103842
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth 9p slowness might be due to a bug in qemu's 9p implementation which I've submitted [a patch](https://lists.nongnu.org/archive/html/qemu-devel/2022-10/msg00370.html) for upstream.
