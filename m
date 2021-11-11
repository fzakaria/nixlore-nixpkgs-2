From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazel_4 fails to build on aarch64-darwin
Date: Thu, 11 Nov 2021 00:31:53 +0000
Message-ID: <134758.c965885763@nixpkgs.nixlore.dev>
In-Reply-To: <134758@nixpkgs.nixlore.dev>
References: <134758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/134758#issuecomment-965885763
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm going to try to tackle this.

Edit: see https://github.com/bazelbuild/bazel/issues/14216, this seems to be an upstream issue not related to Nix.
Is there anyone on an M1 machine running Big Sur that can either get `bazel_4` to build, or reproduce the error outlined in [this comment](https://github.com/NixOS/nixpkgs/issues/134758#issuecomment-940384499)? I'm on Monterey so I can't easily test.

Please apply [this patch](https://gist.github.com/winterqt/ccc9edefc003e3a41c10be73a581b72a) if you get an error about `md5sum` invocations.
