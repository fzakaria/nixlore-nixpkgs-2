From: "MarekPasnikowski" <MarekPasnikowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failure of LLVM build from source (missing zlib module)
Date: Sat, 31 Oct 2020 09:46:42 +0000
Message-ID: <102195.c719910738@nixpkgs.nixlore.dev>
In-Reply-To: <102195@nixpkgs.nixlore.dev>
References: <102195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102195#issuecomment-719910738
X-GitHub-Login: MarekPasnikowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Of course, only after writing the report and right before going to sleep, I had the "brilliant idea" of garbage collecting everything and starting from scratch.

I did see zlib be built as the third or fourth derivation. After a night of compilation, it is still going. LLVM work seems not to be started yet, because I can see it only in the "These derivations will be built" section of the output.

I will keep observing the compilation process and share more of my thoughts when LLVM gets actually built without errors. I may be still waiting for the same failure to occur.
