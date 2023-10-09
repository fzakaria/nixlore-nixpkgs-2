From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pybind11: work around clang check
Date: Mon, 09 Oct 2023 14:57:35 +0000
Message-ID: <253031.r1664681612@nixpkgs.nixlore.dev>
In-Reply-To: <253031@nixpkgs.nixlore.dev>
References: <253031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253031#pullrequestreview-1664681612
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Builds with current stdenv and the error reproduces when based on the LLVM 16 bump, and this fixes it. LGTM

Reviewed-by: toonn <toonn@users.noreply.github.com>
