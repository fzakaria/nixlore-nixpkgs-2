From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `error: cannot coerce a set to a string` when using `makePythonPath` on packages from the `unstable` or `master` channels
Date: Fri, 03 Feb 2023 19:54:11 +0000
Message-ID: <214264.c1416335744@nixpkgs.nixlore.dev>
In-Reply-To: <214264@nixpkgs.nixlore.dev>
References: <214264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214264#issuecomment-1416335744
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

support for the env attr was added after 22.11, i think to fix this on your end you should use makePythonPath from unstable or change callPackage to be from unstable
