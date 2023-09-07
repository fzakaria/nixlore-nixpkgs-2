From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add pipewire support (8.1 feature)
Date: Thu, 07 Sep 2023 21:26:39 +0000
Message-ID: <253660.c1710790263@nixpkgs.nixlore.dev>
In-Reply-To: <253660@nixpkgs.nixlore.dev>
References: <253660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253660#issuecomment-1710790263
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Caused a infinite recursion in cross builds which use the emulator, fix in https://github.com/NixOS/nixpkgs/pull/253913
