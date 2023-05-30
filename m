From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm_{10..13}: backport gcc-13 fixes
Date: Tue, 30 May 2023 18:35:36 +0000
Message-ID: <234957.c1568893754@nixpkgs.nixlore.dev>
In-Reply-To: <234957@nixpkgs.nixlore.dev>
References: <234957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234957#issuecomment-1568893754
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have yet to run a build but this looks good to me; both patches were backported to LLVM 14 in upstream ([1](https://github.com/llvm/llvm-project/commit/a517f3439671f18327ada0f5d8ca328934cc337e), [2](https://github.com/llvm/llvm-project/commit/4d039a7a71899038b3bc6ed6fe5a8a48d915caa0)) and the `Base64.h` patch indeed isn't applicable prior to LLVM 11.

---

@trofli have you tried building `llvm_{5..9}` with gcc-13? It seems like the `Signals.h` patch would be applicable for those.
