From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steamrt copy of libcurl-gnutls.so.4 segfaults when used in steam fhs-env
Date: Sat, 12 Nov 2022 21:28:07 +0000
Message-ID: <154479.c1312576536@nixpkgs.nixlore.dev>
In-Reply-To: <154479@nixpkgs.nixlore.dev>
References: <154479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154479#issuecomment-1312576536
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heads up, I possibly observed this issue today for another game on nixpkgs-unstable at this commit: https://github.com/NixOS/nixpkgs/commit/5f588eb4a958f1a526ed8da02d6ea1bea0047b9f (10th Nov).

Your workaround of including `curlWithGnuTls.out` in the extraPkgs appears to work there for me.
