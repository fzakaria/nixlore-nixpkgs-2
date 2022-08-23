From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils: 2.38 -> 2.39
Date: Tue, 23 Aug 2022 07:04:02 +0000
Message-ID: <185297.c1223640056@nixpkgs.nixlore.dev>
In-Reply-To: <185297@nixpkgs.nixlore.dev>
References: <185297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185297#issuecomment-1223640056
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added `2.38` release for `libbfd` and `libopcodes` to allow pinning individual tools to it.

- [x] Also proposed 2.38 holdback release against `master` as: https://github.com/NixOS/nixpkgs/pull/187972.

That way we can pin tools to it regardless of status of this PR. The changes should be a no-op as derivation of `libbfd` / `libbfd_2_38` will be identical in `master`.
