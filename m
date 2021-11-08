From: "akscram" <akscram@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustc 1.55.0 intermittently crashes with SIGABRT while compiling the bitfield crate on macOs Monterey
Date: Mon, 08 Nov 2021 13:20:09 +0000
Message-ID: <144704.c963143684@nixpkgs.nixlore.dev>
In-Reply-To: <144704@nixpkgs.nixlore.dev>
References: <144704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144704#issuecomment-963143684
X-GitHub-Login: akscram
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @kira-bruneau! It seems that the problem reproduces intermittently rather than constantly and also it seems that some crates have higher chances of reproducing this problem than others. I had to run nix commands under a while loop to get them succeeded, it takes some time though.
