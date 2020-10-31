From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failure of LLVM build from source (missing zlib module)
Date: Sat, 31 Oct 2020 14:57:07 +0000
Message-ID: <102195.c719944880@nixpkgs.nixlore.dev>
In-Reply-To: <102195@nixpkgs.nixlore.dev>
References: <102195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102195#issuecomment-719944880
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't claim to be an expert on this stuff, but I think `python` during the `llvm` build refers to a bootstrap version, so maybe that doesn't have `zlib` support? But its strange that you get this error, while hydras `llvm` builds just fine..
can you share exact build instructions / config?
