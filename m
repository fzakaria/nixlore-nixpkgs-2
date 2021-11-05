From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [staging] firefox fails to build (seemingly after rust-1.56 update)
Date: Fri, 05 Nov 2021 00:01:19 +0000
Message-ID: <144670.c961523417@nixpkgs.nixlore.dev>
In-Reply-To: <144670@nixpkgs.nixlore.dev>
References: <144670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144670#issuecomment-961523417
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume this is due to the move from llvm12 to llvm13, which firefox inherits from rustc.llvmPackages since a0201d653ed480fe076b7f89a4eb1fa136f14b8b.
