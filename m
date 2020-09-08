From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mitmproxy: convert to python3Packages
Date: Tue, 08 Sep 2020 09:45:25 +0000
Message-ID: <93701.c688753419@nixpkgs.nixlore.dev>
In-Reply-To: <93701@nixpkgs.nixlore.dev>
References: <93701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93701#issuecomment-688753419
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Though I think you might have got the patch's hash wrong (I get 1z5r8izg5nvay01ywl3xc6in1vjfi9f144j057p3k5rzfliv49gg). And it's always nice to give fetchpatch patches a name, e.g. name = "urwid-lt-2.1.0.patch";

Indeed, thanks! Done.

> And this'll need a rebase so that it survives the big python-packages.nix sort of 2020.

Done.

Additionally, the derivation now runs all the tests except one. All tests pass on NixOS. Builds and works on macOS 10.15.6.
