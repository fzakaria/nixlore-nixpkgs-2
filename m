From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust-analyzer: 2020-08-24 -> 2020-09-14 and some clean-up
Date: Fri, 18 Sep 2020 16:37:22 +0000
Message-ID: <97444.c694968181@nixpkgs.nixlore.dev>
In-Reply-To: <97444@nixpkgs.nixlore.dev>
References: <97444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97444#issuecomment-694968181
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using node2nix outside of `nodePackages` is generally frowned upon [[1],[2]] even if it's only used as a build dependency [[3],[4]]. The guideline for node.js packaging [[5]], however, states that "the package set should only provide end user software package," and this has been pointed out in another issue [[6]], but I think it's best to stick with the currently accepted practice for now because no decision has been reached yet.

[1]: https://github.com/NixOS/nixpkgs/pull/78810
[2]: https://github.com/NixOS/nixpkgs/pull/49413
[3]: https://github.com/NixOS/nixpkgs/pull/68820
[4]: https://github.com/NixOS/nixpkgs/pull/69219
[5]: https://github.com/NixOS/nixpkgs/blob/2b575c5f1f287293a5dbfab3e9963519e713fd3b/doc/languages-frameworks/node.section.md
[6]: https://github.com/NixOS/nixpkgs/issues/82662
