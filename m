From: "twesterhout" <twesterhout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] halide: 15.0.1 -> 16.0.0
Date: Wed, 23 Aug 2023 10:20:18 +0000
Message-ID: <250545.c1689697600@nixpkgs.nixlore.dev>
In-Reply-To: <250545@nixpkgs.nixlore.dev>
References: <250545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250545#issuecomment-1689697600
X-GitHub-Login: twesterhout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overview of CI tests:
- aarch64-linux, x86_64-linux, and aarch64-darwin build and pass the tests
- x86_64-darwin is timing out (but at least not failing to compile as before)

I would say that this is ready to be merged, seeing as this is essentially just a version bump.
