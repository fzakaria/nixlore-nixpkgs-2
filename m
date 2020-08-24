From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensorflow: 1.15.2 -> 1.15.3
Date: Mon, 24 Aug 2020 20:11:20 +0000
Message-ID: <93177.c679340901@nixpkgs.nixlore.dev>
In-Reply-To: <93177@nixpkgs.nixlore.dev>
References: <93177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93177#issuecomment-679340901
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tensorflow doesn't seem to build for me with python 3.7 or 3.6, did it build for you when you opened this PR?

I started this PR before leaving for vacation and I just got back. I can't really remember, but I think it did not finish successfully.

> I'm skeptical you can get tensorflow 1.15 to work with anything but bazel 0.26 - see [tensorflow/tensorflow:configure.py@`v1.15.3`#L52-L53](https://github.com/tensorflow/tensorflow/blob/v1.15.3/configure.py?rgh-link-date=2020-08-20T01%3A15%3A28Z#L52-L53).

I am not trying to build tensorflow with an updated bazel version, it's just that dm-sonnet is build with bazel 3 and tensorflow needs to be build as a dependency. I don't fully understand why. :thinking:
