From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_*.clangUseLLVM: add libunwind to lib search path (#201591)
Date: Fri, 10 Mar 2023 23:49:59 +0000
Message-ID: <220520.c1464664999@nixpkgs.nixlore.dev>
In-Reply-To: <220520@nixpkgs.nixlore.dev>
References: <220520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220520#issuecomment-1464664999
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess that brings us to the old question of whether `clangUseLLVM` should be used/usable for anything else but as an implementation detail of how `pkgsLLVM.stdenv` is bootstrapped. But since it is exposed so prominently it should probably do something, @Ericson2314?
