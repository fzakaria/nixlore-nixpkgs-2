From: "TheSirC" <TheSirC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnum4 blocks package build on armv7 architectures
Date: Tue, 17 Jan 2023 08:23:38 +0000
Message-ID: <211120.c1385010755@nixpkgs.nixlore.dev>
In-Reply-To: <211120@nixpkgs.nixlore.dev>
References: <211120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211120#issuecomment-1385010755
X-GitHub-Login: TheSirC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One thing I may suggest is to try is to build `/bin/sh` _statically_ yourself and try to mount it using `sandbox-paths` into /bin/sh of the sandbox.

Thank you very much for your suggestion ! I will give it a try.


I do think that the situation is not optimal : building on the host platform ought to be self-standing.
