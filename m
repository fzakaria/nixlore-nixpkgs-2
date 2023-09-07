From: "cyber-murmel" <cyber-murmel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `pkgsCross.aarch64-multiplatform.klipper` fails when cross compiling on x86_64
Date: Thu, 07 Sep 2023 23:38:54 +0000
Message-ID: <253914.c1710890347@nixpkgs.nixlore.dev>
In-Reply-To: <253914@nixpkgs.nixlore.dev>
References: <253914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253914#issuecomment-1710890347
X-GitHub-Login: cyber-murmel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`${stdenv.cc.targetPrefix}` seems to resolve to an empty string.
looking at the patched sources, I can see that I can change the offending line in the source, but the targetPrefix variable seems empty
