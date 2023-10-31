From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_*.clangUseLLVM: add libunwind to lib search path (#201591)
Date: Tue, 31 Oct 2023 22:01:53 +0000
Message-ID: <220520.r1707301209@nixpkgs.nixlore.dev>
In-Reply-To: <220520@nixpkgs.nixlore.dev>
References: <220520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220520#pullrequestreview-1707301209
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think @sternenseemann's question is the right one. It would be nicer to have something other than `clangUseLLVM` intended for use outside of `stdenv` but in the interim I think it makes sense to merge this fix.

It would be nice if we could have a test guarding against regressions but that doesn't need to block this PR.

@SharzyL thanks for your patience.

Reviewed-by: rrbutani <rrbutani@users.noreply.github.com>
