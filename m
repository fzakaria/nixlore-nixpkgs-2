From: "tnytown" <tnytown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsMacport: build fails on aarch64-darwin
Date: Wed, 05 Apr 2023 02:45:57 +0000
Message-ID: <127902.c1496845355@nixpkgs.nixlore.dev>
In-Reply-To: <127902@nixpkgs.nixlore.dev>
References: <127902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127902#issuecomment-1496845355
X-GitHub-Login: tnytown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would you be interested into turning your writeup into a PR? I am interested into dropping LLVM6 and emacsMacport is the last obstacle for this.

I'll be open to doing this, @RaitoBezarius! Unfortunately, my changes do not completely fix the issues with the Mac port. As mentioned earlier, there are still bugs with OS integration. I'm still working on fixing those issues, at which point I plan on upstreaming the changes for a more permanent solution.

If there's any appetite for it, I can try to get these changes as-is into nixpkgs, keeping these issues in mind. Another option is to just mark the package as broken.
