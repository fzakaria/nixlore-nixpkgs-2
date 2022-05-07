From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: noto-fonts-cjk: does not display correctly since #166600
Date: Sat, 07 May 2022 19:09:48 +0000
Message-ID: <171976.c1120267037@nixpkgs.nixlore.dev>
In-Reply-To: <171976@nixpkgs.nixlore.dev>
References: <171976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171976#issuecomment-1120267037
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd hazard a guess that Discord isn't actually using the system harfbuzz. Browsers seem to bundle their own copy in their source trees:

https://chromium.googlesource.com/chromium/src/third_party/+/refs/heads/main/harfbuzz-ng/README.chromium
