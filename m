From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlab 3.2.0 build failed
Date: Sun, 07 Nov 2021 03:04:02 +0000
Message-ID: <140369.c962544042@nixpkgs.nixlore.dev>
In-Reply-To: <140369@nixpkgs.nixlore.dev>
References: <140369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140369#issuecomment-962544042
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure why, but I wasn't having this problem before and I'm able to reproduce it now. I tried running the failing command and got this:
> 
> ```
> rustc(24428,0x700009741000) malloc: *** error for object 0x600002b81000: pointer being freed was not allocated
> rustc(24428,0x700009741000) malloc: *** set a breakpoint in malloc_error_break to debug
> ```
> 
> This seems like a bug in the Rust compiler 😞 (or maybe a bug in the way malloc is implemented on macOS?)

Maybe rustc bug, some rust package not work, not only telab, but aarch64-darwin haven't the bug, i don't know why, i just change my system darwin to nixos.
So the issue i can't continue test, sorry! 😞
