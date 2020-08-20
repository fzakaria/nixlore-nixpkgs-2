From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensorflow: 1.15.2 -> 1.15.3
Date: Thu, 20 Aug 2020 01:15:28 +0000
Message-ID: <93177.c676839657@nixpkgs.nixlore.dev>
In-Reply-To: <93177@nixpkgs.nixlore.dev>
References: <93177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93177#issuecomment-676839657
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm skeptical you can get tensorflow 1.15 to work with anything but bazel 0.26 - see https://github.com/tensorflow/tensorflow/blob/v1.15.3/configure.py#L52-L53.

Is tensorflow 1 still being actively used in the community? I was hoping we could fix tensorflow 2 derivations, then remove the tensorflow 1 stuff.
