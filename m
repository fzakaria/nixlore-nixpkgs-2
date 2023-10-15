From: "SharzyL" <SharzyL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_*.clangUseLLVM: add libunwind to lib search path (#201591)
Date: Sun, 15 Oct 2023 03:00:21 +0000
Message-ID: <220520.c1763249976@nixpkgs.nixlore.dev>
In-Reply-To: <220520@nixpkgs.nixlore.dev>
References: <220520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220520#issuecomment-1763249976
X-GitHub-Login: SharzyL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased the commit and added conditioning on `!isWasm` now.
