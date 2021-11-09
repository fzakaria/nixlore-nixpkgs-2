From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chickenPackages_5.chicken: fix cross-compilation
Date: Tue, 09 Nov 2021 21:53:41 +0000
Message-ID: <145194.r801902993@nixpkgs.nixlore.dev>
In-Reply-To: <145194@nixpkgs.nixlore.dev>
References: <145194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145194#pullrequestreview-801902993
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Make sure that it also works with clang / compilers with a different prefix.

Otherwise, LGTM.

Tested building `chickenPackages_5.chicken` as native build and cross-compiled to `aarch64-multiplatform`.

Tested both native version and cross version by running `csi` (using qemu-aarch64 for the cross case). I don't know the language and haven't actually tried any expressions, but the interpreter seems to at least run.
