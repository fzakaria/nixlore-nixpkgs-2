From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_*.clangUseLLVM: add libunwind to lib search path (#201591)
Date: Sat, 14 Oct 2023 14:25:41 +0000
Message-ID: <220520.c1762929579@nixpkgs.nixlore.dev>
In-Reply-To: <220520@nixpkgs.nixlore.dev>
References: <220520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220520#issuecomment-1762929579
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cc @reckenrode are you aware of whether this could cause problems on darwin?

I shouldn’t think so. The only risk would be if it could cause an infinite recursion, but the ofborg eval check should catch that.
