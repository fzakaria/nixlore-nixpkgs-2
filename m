From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 300x regression in binutils `strip` performance
Date: Wed, 07 Jul 2021 14:52:22 +0000
Message-ID: <129467.c875671928@nixpkgs.nixlore.dev>
In-Reply-To: <129467@nixpkgs.nixlore.dev>
References: <129467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129467#issuecomment-875671928
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

try applying the patch with fetchpatch and if it works make a pr targeting staging 
https://sourceware.org/git/?p=binutils-gdb.git;a=patch;h=956ea65cd707707c0f725930214cbc781367a831;hp=c3cfd9eb5ba7b58fae227b539e3a683e76208921
