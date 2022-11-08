From: "divanorama" <divanorama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_5: 5.2.0 -> 5.3.2
Date: Tue, 08 Nov 2022 20:26:03 +0000
Message-ID: <200033.c1307786241@nixpkgs.nixlore.dev>
In-Reply-To: <200033@nixpkgs.nixlore.dev>
References: <200033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200033#issuecomment-1307786241
X-GitHub-Login: divanorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python3Packages.jaxlib and python3Packages.tensorflow on x86_64-darwin failures seem to be unrelated
https://github.com/bazelbuild/bazel/issues/5127
https://github.com/bazelbuild/bazel/issues/15359

bazel, bazel.passthru.tests on aarch64-darwin is bazel_3 failing on installCheckPhase, should also be unrelated
