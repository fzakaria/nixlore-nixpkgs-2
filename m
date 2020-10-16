From: "DieGoldeneEnte" <DieGoldeneEnte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lldb_{10, 11}: polish the cmakeFlags
Date: Fri, 16 Oct 2020 17:25:07 +0000
Message-ID: <100070.c710266669@nixpkgs.nixlore.dev>
In-Reply-To: <100070@nixpkgs.nixlore.dev>
References: <100070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100070#issuecomment-710266669
X-GitHub-Login: DieGoldeneEnte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is set for llvm, because some packages seem to need it (4731485ca2edefcb95f5512907c1b90adafc1eb3)and it is set on clang, because a mismatch can lead to problems with clang-plugins.
I don't know if it changes something for lldb, I just think it makes sense to keep it the same everywhere (at least where it is needed/given).
