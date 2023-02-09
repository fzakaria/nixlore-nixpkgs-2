From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] portaudio: build with jack support
Date: Thu, 09 Feb 2023 12:10:09 +0000
Message-ID: <215284.c1424089097@nixpkgs.nixlore.dev>
In-Reply-To: <215284@nixpkgs.nixlore.dev>
References: <215284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215284#issuecomment-1424089097
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the CI failures on `{aarch64,x86_64}-darwin` are unrelated to the PR since the CI tries to compile LLVM which timeouts after 60 minutes.

Locally this works fine when I apply this patch on top of master.
