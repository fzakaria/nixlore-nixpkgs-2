From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failure of LLVM build from source (missing zlib module)
Date: Tue, 10 Nov 2020 13:31:40 +0000
Message-ID: <102195.c724703306@nixpkgs.nixlore.dev>
In-Reply-To: <102195@nixpkgs.nixlore.dev>
References: <102195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102195#issuecomment-724703306
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are packages, which may or may not correspond to python modules. One package can provide more then one module, in principle, and some modules may be "built in".  I think `zlib` is such a "built in" module in python, but requires the `zlib` library as a dynamically loaded dependency.
