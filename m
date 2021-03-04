From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsCross.aarch64-multiplatform.expect: configure: error: Expect can't be cross compiled
Date: Thu, 04 Mar 2021 05:58:52 +0000
Message-ID: <114983.c790318232@nixpkgs.nixlore.dev>
In-Reply-To: <114983@nixpkgs.nixlore.dev>
References: <114983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114983#issuecomment-790318232
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has this ever worked? This looks like an error message saying they explicitly don't support cross-compilation.

Alternatively, it looks like a ton of people are already patching around this: https://github.com/search?l=Diff&q=%22Expect+can%27t+be+cross+compiled%22&type=Code
