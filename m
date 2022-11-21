From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] cling: update to 0.9
Date: Mon, 21 Nov 2022 22:47:03 +0000
Message-ID: <202114.c1322755879@nixpkgs.nixlore.dev>
In-Reply-To: <202114@nixpkgs.nixlore.dev>
References: <202114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202114#issuecomment-1322755879
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you attach the result of cmake --trace-expand ...?

Here you go: https://gist.github.com/thomasjm/5fc4d0c562fe04ac7c242e3d0d723ce7

> For ROOT the compilation fails without this one

:+1: I'll look into that after we get past CMake issues

> LLVM9 was released broken, we need to pick up a patch from our patches again...

If later LLVM9 was fixed then Nix likely picked it up already
