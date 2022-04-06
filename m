From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mips64: have mips64el chips auto-detect abi=n64
Date: Wed, 06 Apr 2022 17:00:03 +0000
Message-ID: <161159.c1090495575@nixpkgs.nixlore.dev>
In-Reply-To: <161159@nixpkgs.nixlore.dev>
References: <161159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161159#issuecomment-1090495575
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased and commit comment updated to clarify that assumptions are being introduced only for the ABI.  The CPU type is detected by the `nix` interpreter and the endianness comes from the OS kernel.

Also clarifies that the ABI choice is the same one Debian uses.
