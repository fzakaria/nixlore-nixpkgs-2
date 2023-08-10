From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fixes for pkgsLLVM with llvmPackages_{15,16,git}
Date: Thu, 10 Aug 2023 22:35:55 +0000
Message-ID: <246577.c1674012981@nixpkgs.nixlore.dev>
In-Reply-To: <246577@nixpkgs.nixlore.dev>
References: <246577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246577#issuecomment-1674012981
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RaitoBezarius I wasn't able to get time to dig into this for now, unfortunately I had store corruption which manifested in an awkward way and wasn't quickly revealed. I'll be back next week. Is it possible to consider accepting the improvements to LLVM 16 and then addressing LLVM 15 and git separately? I'm interested in seeing those work well as well, it's just a matter of getting time for it. My hope is that if key ideas are present on master for LLVM 16 at least, then those fixes can make their way to the other versions over time.
