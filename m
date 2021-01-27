From: "divanorama" <divanorama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] bazel_4: init at 4.0.0
Date: Wed, 27 Jan 2021 07:27:15 +0000
Message-ID: <106984.c768092917@nixpkgs.nixlore.dev>
In-Reply-To: <106984@nixpkgs.nixlore.dev>
References: <106984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106984#issuecomment-768092917
X-GitHub-Login: divanorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, I don't know how to test on darwin, is there a public VM image or something?
Added `--verbose_failures` to build, so hopefully it can show if it is clang/gcc from nixpkgs, or from host, that is failing.
But other than that maybe we could merge it with broken flag on darwin and try investigating further?
