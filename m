From: "DieGoldeneEnte" <DieGoldeneEnte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lldb_{10, 11}: polish the cmakeFlags
Date: Fri, 16 Oct 2020 16:20:25 +0000
Message-ID: <100070.c710167621@nixpkgs.nixlore.dev>
In-Reply-To: <100070@nixpkgs.nixlore.dev>
References: <100070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100070#issuecomment-710167621
X-GitHub-Login: DieGoldeneEnte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why do you disable RTTI for lldb? I think it would make more sense to enable it, since it is enabled for llvm/clang.
