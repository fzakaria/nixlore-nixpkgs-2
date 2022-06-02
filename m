From: "athas" <athas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ispc: unstable-2021-04-02 -> 1.18.0, (co-)maintain
Date: Thu, 02 Jun 2022 13:02:38 +0000
Message-ID: <173136.c1144837914@nixpkgs.nixlore.dev>
In-Reply-To: <173136@nixpkgs.nixlore.dev>
References: <173136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173136#issuecomment-1144837914
X-GitHub-Login: athas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ISPC binary release uses LLVM 13.  I don't know if ISPC has a build-from-source LLVM support policy; it's certainly not written down.  Building ISPC with the default LLVM in Nixpkgs produces an operational ISPC.
