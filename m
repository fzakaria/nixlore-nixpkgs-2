From: "kangaroo" <kangaroo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/x11/hardware/libinput: enable by default
Date: Thu, 18 May 2023 03:52:34 +0000
Message-ID: <231293.c1552364356@nixpkgs.nixlore.dev>
In-Reply-To: <231293@nixpkgs.nixlore.dev>
References: <231293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231293#issuecomment-1552364356
X-GitHub-Login: kangaroo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Merging this breaks the default build on riscv, as libinput has a valgrind dependency, which is not supported on riscv yet.
