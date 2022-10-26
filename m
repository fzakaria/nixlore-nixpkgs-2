From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MuPDF thinks it wasn't built with a new-enough FreeGLUT, yet there doesn't appear to exist a new-enough FreeGLUT for it
Date: Wed, 26 Oct 2022 15:23:32 +0000
Message-ID: <104017.c1292218474@nixpkgs.nixlore.dev>
In-Reply-To: <104017@nixpkgs.nixlore.dev>
References: <104017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104017#issuecomment-1292218474
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i don't expect https://github.com/dcnieho/FreeGLUT/pull/62 to be merged. I quickly tried to rebase the mupdf patch series on the latest FreeGLUT, but somewhere made a mistake (mupdf launches, but crashes at first keypress).
I probably won't get things fixed before 22.11 branch-off, but backports should be possible at any time.
