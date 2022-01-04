From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Disable MEMPROF on aarch64+musl
Date: Tue, 04 Jan 2022 18:26:21 +0000
Message-ID: <152323.r843876353@nixpkgs.nixlore.dev>
In-Reply-To: <152323@nixpkgs.nixlore.dev>
References: <152323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152323#pullrequestreview-843876353
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The commit message should be prefixed with `llvmPackages_13.compiler-rt: `. If this is also required for `llvmPackages_git.compiler-rt` you should add it there as well - otherwise it will be missing again for `llvmPackages_14`. Other than that the diff looks fine to me. Thanks.

Btw: I'm only adding new LLVM versions for Chromium. For a proper review @Ericson2314 and @sternenseemann should be pinged (AFAIK - IIRC this doesn't work inside a review comment). CI should also ping all LLVM maintainers if the commit message is prefixed correctly.
