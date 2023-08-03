From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fixes for pkgsLLVM with llvmPackages_{15,16,git}
Date: Thu, 03 Aug 2023 03:38:23 +0000
Message-ID: <246577.c1663244848@nixpkgs.nixlore.dev>
In-Reply-To: <246577@nixpkgs.nixlore.dev>
References: <246577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246577#issuecomment-1663244848
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The aarch64-darwin stdenv built after I made the cc-flags change conditional. I’m building x86_64-darwin now, which I’ll check in the morning.

I deleted my comments regarding `-Wno-implicit-function-declaration` because I missed that it was for a specific clang. I do wonder whether it’s really necessary considering #234710 will require fixing those issues anyway, and many have been fixed already, but since it doesn’t really affect Darwin, I’m less concerned about it.
