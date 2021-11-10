From: "liji-canva" <liji-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazel_4 fails to build on aarch64-darwin
Date: Wed, 10 Nov 2021 23:14:21 +0000
Message-ID: <134758.c965829077@nixpkgs.nixlore.dev>
In-Reply-To: <134758@nixpkgs.nixlore.dev>
References: <134758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/134758#issuecomment-965829077
X-GitHub-Login: liji-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same `//examples/cpp:hello-success_test` error. I found out that the binary built from the `cc_test` rule returns with error code 137.  But I don't have enough knowledge to further debug it.
