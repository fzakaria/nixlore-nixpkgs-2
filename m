From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Thu, 24 Dec 2020 10:15:15 +0000
Message-ID: <105026.c750835609@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-750835609
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The difference is not as dramatic for `jq` on Debian Buster, and there `x86_64` is larger, not smaller:

Debian uses GCC, Darwin uses Clang. I was able to find an issue, where this is discussed: https://github.com/android/ndk/issues/21 - It says that GCC defaults to `-Bsymbolic` when linking, affecting both the size and speed of the resulting binaries.
