From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_15.libcxx: specify `LIBCXX_CXX_ABI_{LIBRARY_PATH,INCLUDE_PATHS}` for all cxxabis
Date: Tue, 04 Apr 2023 19:12:58 +0000
Message-ID: <216273.c1496470144@nixpkgs.nixlore.dev>
In-Reply-To: <216273@nixpkgs.nixlore.dev>
References: <216273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216273#issuecomment-1496470144
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies, once again, for the delay; I should have time to finish this and the remaining issues in #213033 this weekend.

---

> This is probably also required for LLVM 16.

I believe this actually isn't; [as mentioned](https://github.com/NixOS/nixpkgs/issues/214524#issuecomment-1429146432) the patch we're applying here is present in LLVM 16.

We'll see though; the goal of the other half of this PR is to actually test the LLVM stdenvs a bit so we can catch issues like these 🤞.
